# Workshop: Function As A Service (FaaS) in Azure Container Apps

A beginner-friendly workshop to learn how to build, containerize, and deploy event-driven Python functions using Azure Functions and Azure Container Apps (ACA).

## 🚀 Overview

This workshop covers the end-to-end journey of a modern serverless application:
1. **Develop**: Create a Python HTTP-triggered function.
2. **Containerize**: Package the function using Docker.
3. **Deploy**: Host the container on Azure Container Apps for automatic scaling and management.

## 📁 Project Structure

*   `slides/`: Presentation materials (Marp/Markdown format).
*   `demo/app/`: The Python Azure Function source code, including `Dockerfile`.
*   `demo/deploy.sh`: Automation script for Azure resource provisioning and deployment.

## ☁️ Development in GitHub Codespaces

This repository is fully configured for [GitHub Codespaces](https://github.com/features/codespaces). If you open this project in a Codespace:
*   **Python 3.11**, **Azure CLI**, **Azure Functions Core Tools**, and **Docker** are pre-installed.
*   The **Python environment** and dependencies are automatically set up.
*   **VS Code Extensions** for Azure, Docker, and Marp are pre-configured.

Just click **Code** -> **Codespaces** -> **Create codespace on main** to get started in seconds.

## 🛠 Prerequisites

If you are developing **locally**, ensure you have the following installed:
*   [Python 3.11+](https://www.python.org/downloads/)
*   [Azure Functions Core Tools](https://learn.microsoft.com/en-us/azure/azure-functions/functions-run-local)
*   [Docker Desktop](https://www.docker.com/products/docker-desktop/)
*   [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli)

## ⚡ Quick Start

### 1. Run Locally
Test the function on your machine before deploying:
```bash
cd demo/app
func start
```
Test the endpoint: `curl "http://localhost:7071/api/hello?name=Beginner"`

### 2. Build and Deploy
Use the provided script to set up Azure resources and deploy the app:
```bash
# Login to Azure first
az login

# Run the deployment script
chmod +x demo/deploy.sh
./demo/deploy.sh
```

## 🧠 Key Learning Outcomes
*   Understand the difference between **Serverless** and **FaaS**.
*   Learn why **Containers** are useful for functions.
*   Master the **Azure Container Apps** scaling model (KEDA).
*   Deploy a real-world API endpoint to the cloud.

---
*Created for the FaaS Beginner Workshop.*
