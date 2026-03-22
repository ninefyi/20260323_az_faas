---
marp: true
title: Function As A Service in Azure Container Apps
theme: default
paginate: true
size: 16:9
---

# Function As A Service in Azure Container Apps
## Beginner Workshop

- Duration: 1 hour
- Level: Beginner
- Focus: Learn by building and deploying a real function

---

# Agenda

1. Why serverless and FaaS matter
2. Azure Container Apps basics
3. Azure Functions + Container Apps architecture
4. Live demo end-to-end
5. Best practices, pricing, and Q&A

---

# Learning Outcomes

By the end, you will be able to:

- Explain FaaS in simple terms
- Describe why Azure Container Apps is useful for functions
- Build a Python HTTP-triggered function
- Containerize and deploy it to Azure Container Apps
- Understand scaling, cost, and next steps

---

# What Problem Are We Solving?

Many teams want:

- Fast API development
- Event-driven execution
- Lower ops burden
- Better cost efficiency

FaaS helps deliver all of these.

---

# What Is Serverless?

Serverless means:

- You focus on code, not server management
- Platform handles provisioning and scaling
- Pay for usage, not idle servers (in many cases)

You still have servers, but you do not manage them directly.

---

# What Is FaaS?

FaaS = Function As A Service

- Write small units of business logic (functions)
- Triggered by events (HTTP, queue, timer, etc.)
- Scale independently and quickly

Think: "Run this function when this event happens."

---

# Why Azure for FaaS?

Azure offers:

- Azure Functions (developer model + triggers)
- Azure Container Apps (container hosting + scaling)
- Strong integrations (Monitor, Key Vault, Event services)

A practical combination for modern apps.

---

# What Is Azure Container Apps?

Azure Container Apps (ACA) is a managed platform for containers.

- No Kubernetes cluster management
- Built-in autoscaling with KEDA
- Easy revisions and traffic splitting
- Great for microservices and event-driven apps

---

# ACA Core Concepts

- Container App: your deployed containerized workload
- Environment: shared boundary for apps, networking, logs
- Revision: immutable version of your app
- Ingress: internal/external endpoint configuration

---

# ACA for Beginners

ACA gives you:

- Simple deployment model
- Scale-to-zero support for many scenarios
- Consistent container-based runtime
- Better control over dependencies

---

# How ACA Scales

ACA can scale based on:

- HTTP requests
- Queue length
- CPU and memory
- Custom event signals (via KEDA)

You define min/max replicas and scaling rules.

---

# Why Containers for Functions?

Containerized functions help when you need:

- Custom dependencies
- Runtime consistency across environments
- Easier packaging for complex apps
- Standard DevOps workflows with images

---

# Azure Functions Refresher

Azure Functions provides:

- Trigger + binding model
- Flexible language choices
- Function-level code organization
- Rich event integrations

We will use an HTTP-triggered Python function.

---

# Functions + ACA: Big Picture

You bring two strengths together:

- Azure Functions programming model
- ACA hosting and scaling platform

Result: event-driven code with container flexibility.

---

# Architecture Overview

Flow for this workshop:

1. Request calls `/api/hello`
2. Function code executes
3. Response returned to caller
4. ACA scales based on incoming traffic

---

# Components in Today Demo

- Python Azure Functions app
- Dockerfile for container build
- Azure Container Registry (ACR)
- Azure Container Apps Environment
- Azure Container App deployment

---

# Demo Scenario

We build a simple greeting API:

- Endpoint: `GET /api/hello?name=...`
- Returns a personalized message
- Useful to understand triggers, deployment, and scale

---

# Prerequisites

Install locally:

- Python 3.11+
- Azure Functions Core Tools
- Docker Desktop
- Azure CLI
- Optional: VS Code extensions for Azure and Functions

---

# Workshop Folder Structure

```text
20260323_FAAS/
  slides/
    presentation.md
  demo/
    deploy.sh
    app/
      function_app.py
      host.json
      local.settings.json
      requirements.txt
      Dockerfile
      .dockerignore
```

---

# Function Code Walkthrough (1/2)

`function_app.py`

- `FunctionApp()` creates app host
- `@app.route(...)` defines HTTP endpoint
- `AuthLevel.ANONYMOUS` allows public test access

---

# Function Code Walkthrough (2/2)

Inside handler:

- Read `name` from query string or JSON body
- Return friendly text response
- Use basic logging for visibility

A small but complete API.

---

# Configuration Files

`host.json`

- Host-level runtime settings
- Logging and extension bundle setup

`local.settings.json`

- Local-only app settings
- Not for production secrets

---

# Dependencies

`requirements.txt`

- `azure-functions`

Keep dependency list minimal for beginner demos.

---

# Dockerfile Walkthrough

Main steps:

1. Use Azure Functions Python base image
2. Install Python dependencies
3. Copy app files into runtime path

This container becomes our deployable artifact.

---

# Local Run: Developer Loop

Typical loop:

1. `cd demo/app`
2. `func start`
3. Test in browser/curl/Postman
4. Edit code and rerun

Fast iteration before cloud deployment.

---

# Quick Test Command

```bash
curl "http://localhost:7071/api/hello?name=Beginner"
```

Expected response:

`Hello, Beginner. Welcome to Azure Functions on Container Apps!`

---

# Build Container Image

From workspace root:

```bash
docker build -t myfunc:v1 ./demo/app
```

Goal: verify the function app packages correctly.

---

# Push Image to ACR

High level steps:

1. Create ACR
2. Login to ACR
3. Tag image with ACR login server
4. Push image

Now Azure can pull your container.

---

# Deploy to Container Apps

Deploy function container with:

- External ingress
- Target port
- Registry credentials
- Environment variables

Then retrieve the app FQDN.

---

# Demo Script Included

`demo/deploy.sh` automates:

- Resource group creation
- ACR creation + push
- ACA environment creation
- Container App deployment
- URL output

Great for repeatable workshop runs.

---

# Live Demo Flow (Timing)

Suggested timing:

- 5 min: explain project files
- 8 min: run locally + test
- 8 min: build and push image
- 8 min: deploy to ACA
- 4 min: test cloud endpoint

---

# Cloud Endpoint Test

After deployment:

```bash
curl "https://<your-app-fqdn>/api/hello?name=Azure"
```

You should get the same greeting from cloud-hosted function.

---

# What Happens on Scaling?

As traffic increases:

- ACA scales replicas up
- Requests distribute across replicas
- When traffic drops, scale can reduce

This helps cost and performance balance.

---

# Revisions in ACA

Every update can create a revision.

Benefits:

- Roll back quickly
- Compare versions
- Route traffic by percentage (advanced)

Good deployment safety net.

---

# Monitoring Basics

Start with:

- App logs
- Request success/failure
- Response latency
- Replica count over time

Visibility is key for production confidence.

---

# Common Beginner Errors

- Wrong target port
- Missing environment variables
- Image tag mismatch
- ACR auth issues
- Local settings mistaken as production config

Troubleshooting is normal.

---

# Security Basics

For beginner projects:

- Never hardcode secrets
- Use managed identity when possible
- Restrict ingress if endpoint is internal
- Validate input in HTTP handlers

Build secure habits early.

---

# Secrets and Configuration

Recommended approach:

- Store sensitive values in Azure Key Vault
- Inject into app via secure config
- Separate local dev and cloud settings

Keep secret management out of source code.

---

# Cost Model Simplified

You usually pay for:

- Compute resources consumed
- Request/load-driven scaling usage
- Supporting services (ACR, logs, networking)

Design for efficient scaling.

---

# Performance Tips for Beginners

- Keep functions small and focused
- Avoid heavy startup work
- Reuse clients/connections
- Return quickly for HTTP requests

Simple design often performs best.

---

# Choosing Trigger Types Later

Beyond HTTP, Functions can use:

- Timer trigger
- Queue trigger
- Event Grid trigger
- Service Bus trigger

Same programming model, different event source.

---

# Real-World Use Cases

- Lightweight APIs for web/mobile
- Background tasks from queues
- File processing pipelines
- Notifications and workflow automation

FaaS fits event-driven systems naturally.

---

# When to Use This Pattern

Use Functions on ACA when you want:

- Event-driven functions
- Container customization
- Managed scaling without Kubernetes ops

It is a practical middle ground.

---

# Demo Recap

We completed:

- Wrote an HTTP function in Python
- Ran locally
- Containerized with Docker
- Pushed image to ACR
- Deployed to Azure Container Apps

End-to-end in one workshop.

---

# Beginner Checklist

After this workshop, you can:

- Build one function app from scratch
- Understand container deployment flow
- Explain FaaS + ACA fundamentals
- Continue with more triggers and integrations

---

# Suggested Homework

Try these small extensions:

1. Add `/api/time` endpoint
2. Add simple input validation
3. Add a queue-trigger function
4. Add Application Insights logging

---

# Next Learning Path

1. Learn event triggers deeply
2. Add CI/CD pipeline
3. Introduce managed identity + Key Vault
4. Add monitoring dashboards and alerts

---

# Workshop Resources

Useful docs:

- Azure Functions documentation
- Azure Container Apps documentation
- KEDA autoscaling concepts
- Azure CLI reference for ACA

Use official docs as your source of truth.

---

# Q&A

Ask anything:

- Architecture
- Local setup
- Deployment steps
- Scaling behavior
- Cost and best practices

---

# Thank You

Function As A Service in Azure Container Apps

- Keep experimenting
- Start small, iterate fast
- Build with confidence
