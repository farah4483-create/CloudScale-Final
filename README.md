# CloudScale - Final Project

## Project Overview

CloudScale is a Cloud Computing and DevOps project
that demonstrates containerization, Infrastructure
as Code, Kubernetes orchestration, and automated
CI/CD using GitHub Actions.

## Developed By

- Farah
- Rowaida

## Technologies Used

- HTML and CSS
- Nginx
- Docker
- Kubernetes
- Kind
- Terraform / OpenTofu
- Microsoft Azure
- GitHub Actions

## Project Features

- Custom Docker Image
- Health Endpoint
- Kubernetes Deployment with 3 Replicas
- LoadBalancer Service
- Readiness and Liveness Probes
- Automated Build and Testing
- Manual Deployment Approval
- Automated Kubernetes Deployment

## Project Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Docker Build]
    D --> E[Application Testing]
    E --> F[Manual Approval]
    F --> G[Kubernetes Cluster]
    G --> H[LoadBalancer Service]
    H --> I[3 Application Pods]
```

## Run with Docker

```bash
docker build -t cloudscale-final:v1 .
docker run -d -p 8080:80 cloudscale-final:v1
```

Open: http://localhost:8080

## Run with Local Kubernetes

```bash
kubectl --context docker-desktop apply -f k8s/deployment-local.yaml
kubectl --context docker-desktop apply -f k8s/service.yaml
kubectl --context docker-desktop get pods
kubectl --context docker-desktop get services
```

Open: http://localhost

## Health Check

The application provides a health endpoint at:

http://localhost/health

Expected response: OK

## CI/CD Pipeline

1. Checkout source code.
2. Build Docker Image.
3. Test the website.
4. Test the health endpoint.
5. Wait for manual approval.
6. Create a Kind Kubernetes cluster.
7. Deploy the application.
8. Verify all replicas.
9. Test the deployed application.

## Azure Infrastructure

Infrastructure configuration and an Azure CI/CD
workflow are included for Azure Container Registry
(ACR) and Azure Kubernetes Service (AKS).

Azure deployment is pending due to subscription
quota restrictions.

## Project Status

- Docker Testing: Successful
- Local Kubernetes: Successful
- Local CI/CD Pipeline: Successful
- Manual Approval: Successful
- Azure Deployment: Pending

## Academic Year

2026
