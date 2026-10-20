# Tech Challenge 2 — AWS EKS Application Deployment with Jenkins CI/CD

## Project Overview

This project demonstrates how to containerize a Python Flask web application using Docker, provision AWS infrastructure using Terraform, deploy the application to Amazon Elastic Kubernetes Service (EKS), and automate deployments using Jenkins.

The application will display **Hello, World!** and will be accessible through an AWS Application Load Balancer (ALB).

The project also includes Kubernetes autoscaling and a GitOps deployment alternative using GitHub Actions and Argo CD.

**Project Status:** In Progress

## Technologies Used

- **Python Flask:** Web application framework.
- **Docker:** Packages the application into a container image.
- **Amazon ECR:** Stores Docker container images.
- **Terraform:** Provisions AWS infrastructure using Infrastructure as Code (IaC).
- **Amazon EKS:** Managed Kubernetes service.
- **Kubernetes:** Orchestrates and manages application containers.
- **Helm:** Manages Kubernetes application deployments.
- **Jenkins:** Automates the CI/CD pipeline.
- **AWS Application Load Balancer:** Routes external traffic to the application.
- **GitHub:** Stores and manages project source code.
- **GitHub Actions and Argo CD:** Provide an alternative GitOps workflow.

## Project Objectives

1. Create a Python Flask application displaying Hello, World!
2. Containerize the application using Docker.
3. Store Docker images in Amazon ECR.
4. Provision an EKS cluster using Terraform.
5. Configure worker node autoscaling from 1 to 4 `t3.small` instances.
6. Deploy the application to Kubernetes using Helm.
7. Configure Horizontal Pod Autoscaling based on 50% CPU or memory utilization.
8. Expose the application through an AWS Application Load Balancer.
9. Create a Jenkins pipeline to build, push, and deploy application updates.
10. Implement a GitOps alternative using GitHub Actions and Argo CD.

## Project Structure

```text
tech-challenge-2-eks-jenkins/
├── app/          # Python Flask application
├── docker/       # Docker configuration
├── terraform/    # AWS infrastructure configuration
├── helm/         # Kubernetes Helm charts
├── jenkins/      # Jenkins pipeline configuration
├── docs/         # Screenshots and documentation
├── .gitignore    # Files excluded from Git
└── README.md     # Project documentation
```

## Planned Deployment Workflow

1. Application code is stored in GitHub.
2. Jenkins retrieves the latest application code.
3. Jenkins builds a Docker image.
4. Jenkins pushes the image to Amazon ECR.
5. Helm and kubectl deploy the application to Amazon EKS.
6. Kubernetes manages the application pods.
7. An Application Load Balancer exposes the application to users.
8. Kubernetes autoscaling adjusts resources according to application demand.

## Installation and Environment Setup

Detailed installation instructions, prerequisites, AWS permissions, and configuration steps will be added as the project progresses.

## Terraform Infrastructure

This section will document the AWS resources created using Terraform, including networking, IAM roles, EKS, worker nodes, and related infrastructure.

## Kubernetes and Helm Deployment

This section will explain the Helm chart, Kubernetes resources, deployment commands, and application configuration.

## Jenkins CI/CD Pipeline

This section will document Jenkins installation, pipeline stages, AWS authentication, Docker image builds, ECR integration, and EKS deployment.

## Autoscaling and Monitoring

This section will explain node autoscaling, Horizontal Pod Autoscaling, CPU and memory utilization targets, and verification procedures.

## GitOps Alternative

A separate `gitops` branch will contain the GitHub Actions and Argo CD implementation.

GitHub Actions will build and push container images to Amazon ECR. Argo CD will synchronize the desired application configuration from Git to Amazon EKS.

## Testing and Verification

Testing instructions and results will be documented after implementation, including application functionality, CI/CD execution, Kubernetes health, and autoscaling behavior.

## Application URL

**Status:** Not yet deployed.

The public application URL will be added after the AWS Application Load Balancer is configured.

## Project Evidence

Screenshots and supporting evidence will be stored in the `docs/` directory.

## Security

AWS credentials, private keys, secrets, and Terraform state files must not be committed to GitHub. Sensitive information will be handled using appropriate secure configuration and credential-management methods.

## Project Cleanup

AWS resource cleanup instructions will be documented to help prevent unnecessary charges after testing and evaluation.

## Author

Dwayne Bulls

**Project:** DevOps Tech Challenge 2

**Repository:** Private GitHub repository shared with the assigned mentor.