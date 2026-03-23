#!/usr/bin/env bash
set -euo pipefail

# Beginner-friendly deployment script for Azure Functions on Azure Container Apps.
# Prerequisites:
# - Azure CLI logged in (`az login`)
# - Docker installed and running
# - Existing Azure subscription access

# ----------------------------
# Editable variables
# ----------------------------
export NAME="20260323"
export RESOURCE_GROUP="rg-faas-workshop"
export LOCATION="eastus"
export ACR_NAME="faasworkshopacr$NAME"
export STORAGE_ACCOUNT_NAME="funcstore$NAME"
export ENV_NAME="aca-faas-env"
export APP_NAME="func-aca-demo"
export IMAGE_NAME="func-aca-demo:v1"

# ----------------------------
# Create resource group
# ----------------------------
az group create \
  --name "$RESOURCE_GROUP" \
  --location "$LOCATION"

# ----------------------------
# Create Azure Container Registry
# ----------------------------
az acr create \
  --resource-group "$RESOURCE_GROUP" \
  --name "$ACR_NAME" \
  --sku Basic \
  --admin-enabled true

# Login to ACR
az acr login --name "$ACR_NAME" --expose-token

# Get ACR login server
ACR_LOGIN_SERVER=$(az acr show --name "$ACR_NAME" --query loginServer -o tsv)
FULL_IMAGE_NAME="$ACR_LOGIN_SERVER/$IMAGE_NAME"

# ----------------------------
# Build and push Docker image
# ----------------------------
az acr build \
  --registry "$ACR_NAME" \
  --image "$IMAGE_NAME" \
  ./app

# ----------------------------
# Create Container Apps environment
# ----------------------------
az containerapp env create \
  --name "$ENV_NAME" \
  --resource-group "$RESOURCE_GROUP" \
  --location "$LOCATION"

# ----------------------------
# Create Storage Account (required by Azure Functions host)
# ----------------------------
az storage account create \
  --name "$STORAGE_ACCOUNT_NAME" \
  --resource-group "$RESOURCE_GROUP" \
  --location "$LOCATION" \
  --sku Standard_LRS

STORAGE_CONNECTION_STRING=$(az storage account show-connection-string \
  --name "$STORAGE_ACCOUNT_NAME" \
  --resource-group "$RESOURCE_GROUP" \
  -o tsv)

# ----------------------------
# Get ACR credentials
# ----------------------------
ACR_USERNAME=$(az acr credential show --name "$ACR_NAME" --query username -o tsv)
ACR_PASSWORD=$(az acr credential show --name "$ACR_NAME" --query passwords[0].value -o tsv)

# ----------------------------
# Deploy Azure Functions container to Container Apps
# ----------------------------
az containerapp create \
  --name "$APP_NAME" \
  --resource-group "$RESOURCE_GROUP" \
  --environment "$ENV_NAME" \
  --image "$FULL_IMAGE_NAME" \
  --target-port 80 \
  --ingress external \
  --registry-server "$ACR_LOGIN_SERVER" \
  --registry-username "$ACR_USERNAME" \
  --registry-password "$ACR_PASSWORD" \
  --min-replicas 0 \
  --max-replicas 10 \
  --secrets "storage-conn=$STORAGE_CONNECTION_STRING" \
  --env-vars FUNCTIONS_WORKER_RUNTIME=python AzureWebJobsStorage=secretref:storage-conn

# ----------------------------
# Show app URL
# ----------------------------
APP_URL=$(az containerapp show \
  --name "$APP_NAME" \
  --resource-group "$RESOURCE_GROUP" \
  --query properties.configuration.ingress.fqdn -o tsv)

echo "Deployment completed."
echo "Try: https://$APP_URL/api/hello?name=Workshop"
