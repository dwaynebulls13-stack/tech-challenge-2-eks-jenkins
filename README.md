
# Tech Challenge 2 - AWS EKS Application Deployment with Jenkins CI/CD

## Project Overview

This project demonstrates how to containerize a Python Flask web application using Docker, provision AWS infrastructure using Terraform, deploy the application to Amazon Elastic Kubernetes Service (EKS), and automate the deployment process using Jenkins.

The Flask application displays:

**Hello, World!**

The application has been successfully deployed to Amazon EKS and verified through Kubernetes port-forwarding.

**Project Status:** Core CI/CD deployment completed and verified. Additional features remain planned.

## Technologies Used

- Python Flask - Web application development
- Docker - Application containerization
- Amazon ECR - Container image storage
- Terraform - Infrastructure as Code
- Amazon EKS - Managed Kubernetes cluster
- Kubernetes - Container orchestration
- Helm - Kubernetes application deployment
- Jenkins - Continuous Integration and Continuous Deployment
- Git and GitHub - Source code management
- PowerShell - Windows-based automation
- AWS CLI - AWS resource management
- kubectl - Kubernetes cluster management

## Project Objectives

### Completed

1. Create a Python Flask application.
2. Containerize the application using Docker.
3. Build and test the Docker image locally.
4. Create an Amazon ECR repository.
5. Push Docker images to Amazon ECR.
6. Provision an Amazon EKS cluster using Terraform.
7. Configure two Kubernetes worker nodes.
8. Deploy the Flask application using Helm.
9. Configure Kubernetes liveness and readiness probes.
10. Configure a Windows Jenkins build agent.
11. Create an automated Jenkins CI/CD pipeline.
12. Automate Docker image builds and ECR pushes.
13. Automate deployment to Amazon EKS using Helm.
14. Verify the deployed application in Chrome.
15. Confirm Kubernetes Pod health and successful deployment.

### Planned or Not Yet Verified

- AWS Application Load Balancer integration
- Kubernetes Horizontal Pod Autoscaling
- Worker node autoscaling configuration
- GitHub Actions and Argo CD GitOps alternative
- Additional monitoring and observability

## Project Structure

```text
tech-challenge-2-eks-jenkins/
|-- app/           Python Flask application
|-- docker/        Dockerfile and container configuration
|-- terraform/     AWS infrastructure configuration
|-- helm/          Kubernetes Helm chart
|-- jenkins/       Jenkins pipeline configuration
|-- docs/          Project documentation and screenshots
|-- .gitignore     Git exclusions
|-- README.md      Project documentation
```

## Application

The application is a lightweight Python Flask web server.

It responds to HTTP requests with:

```text
Hello, World!
```

The application runs inside a Docker container using Gunicorn and listens on port 5000.

## Docker Containerization

The Dockerfile is located at:

`docker/Dockerfile`

To build the application image locally:

```powershell
docker build -t flask-eks-app:v1 -f docker/Dockerfile .
```

To run the container locally:

```powershell
docker run -d --name flask-eks-container -p 5000:5000 flask-eks-app:v1
```

The application can then be accessed at:

`http://127.0.0.1:5000/`

## Amazon ECR

Amazon Elastic Container Registry stores the Docker images created by Jenkins.

AWS Region:

`us-east-2`

ECR Repository:

`flask-eks-app`

Image tags follow the Jenkins build number.

Example:

`build-11`

Successfully verified deployed image:

```text
147885328585.dkr.ecr.us-east-2.amazonaws.com/flask-eks-app:build-11
```

## Terraform Infrastructure

Terraform was used to provision the AWS infrastructure required for the Kubernetes deployment.

The infrastructure includes:

- Amazon EKS cluster
- Kubernetes worker nodes
- Supporting AWS networking and IAM resources

EKS Cluster:

`flask-eks-cluster`

AWS Region:

`us-east-2`

The cluster was verified with:

```powershell
kubectl get nodes
```

Two worker nodes were confirmed in the Ready state.

Infrastructure configuration is maintained in the `terraform/` directory.

## Kubernetes and Helm Deployment

The application is deployed to Amazon EKS using Helm.

Helm Chart:

`helm/flask-app`

Helm Release:

`flask-app`

Kubernetes Namespace:

`default`

The application uses:

- One Flask application replica
- ClusterIP service
- Port 5000
- HTTP liveness probe
- HTTP readiness probe

The liveness and readiness probes use a 10-second timeout and a failure threshold of 5.

The Helm deployment was verified with:

```powershell
helm list -n default
```

Successful automated deployment:

```text
Release: flask-app
Revision: 5
Status: deployed
```

## Jenkins CI/CD Pipeline

Jenkins automates the application build and deployment process.

The Jenkins pipeline configuration is located at:

`jenkins/Jenkinsfile`

The pipeline runs on a Windows Jenkins agent.

### Pipeline Stages

1. Checkout - Retrieve the source code from GitHub.
2. Verify Agent - Confirm required tools are available.
3. Build Docker Image - Build the Flask application container.
4. Push Docker Image to Amazon ECR - Authenticate, tag, and push the image.
5. Deploy to Amazon EKS - Update the existing Helm release using the newly built image.

### CI/CD Workflow

```text
GitHub
   |
   v
Jenkins Pipeline
   |
   v
Docker Image Build
   |
   v
Amazon ECR
   |
   v
Helm Upgrade
   |
   v
Amazon EKS
   |
   v
Flask Application
```

### Successful Pipeline Execution

Jenkins Job:

`flask-eks-cicd`

Successful Build:

`#11`

Deployment Image:

`flask-eks-app:build-11`

Helm Release Revision:

`5`

Pipeline Result:

`SUCCESS`

The pipeline automatically built the application image, pushed it to Amazon ECR, and updated the existing Flask deployment in Amazon EKS.

## Application Testing and Verification

### Verify Worker Nodes

```powershell
kubectl get nodes
```

Expected result:

Two worker nodes reporting Ready.

### Verify Application Pods

```powershell
kubectl get pods -n default
```

Verified result:

```text
NAME                         READY   STATUS    RESTARTS
flask-app-6969588cdb-wzrjw   1/1     Running   0
```

### Verify Deployed Image

```powershell
kubectl get deployment flask-app -n default -o jsonpath="{.spec.template.spec.containers[0].image}"
```

Verified result:

```text
147885328585.dkr.ecr.us-east-2.amazonaws.com/flask-eks-app:build-11
```

### Access the Application

The Kubernetes service currently uses ClusterIP.

To access the application locally:

```powershell
kubectl port-forward service/flask-app 5000:5000 -n default
```

Open Chrome and navigate to:

`http://127.0.0.1:5000/`

Verified response:

```text
Hello, World!
```

The application was successfully tested after Jenkins Build #11 deployed the updated image.

Note: Port-forwarding may need to be restarted after Kubernetes replaces a Pod during deployment.

## Autoscaling and Monitoring

The current application runs with one replica.

Horizontal Pod Autoscaling and worker node autoscaling remain planned objectives.

Kubernetes Pod health has been verified using:

```powershell
kubectl get pods -n default
```

The deployed Flask Pod was confirmed Running and Ready with zero restarts during the verification period.

## Application Load Balancer

The application currently uses a Kubernetes ClusterIP service and is accessed through local port-forwarding.

AWS Application Load Balancer integration has not yet been implemented.

No public application URL is currently documented.

## GitOps Alternative

A future enhancement may use GitHub Actions and Argo CD to implement a GitOps deployment workflow.

The planned approach is:

1. GitHub Actions builds the Docker image.
2. The image is pushed to Amazon ECR.
3. Git stores the desired deployment configuration.
4. Argo CD synchronizes the configuration to Amazon EKS.

This alternative has not yet been implemented.

## Security Considerations

- Do not commit AWS access keys or secret credentials.
- Do not commit private SSH keys.
- Exclude Terraform state files from Git.
- Use appropriate IAM permissions for AWS operations.
- Store Jenkins credentials securely.
- Avoid exposing sensitive configuration in pipeline logs.
- Restrict infrastructure access to authorized users.

The project uses a private GitHub repository.

## Project Evidence

Screenshots and supporting project evidence can be stored in the `docs/` directory.

Recommended evidence includes:

- Successful Jenkins pipeline execution
- Amazon ECR image repository
- EKS worker nodes in Ready state
- Helm deployment status
- Kubernetes Pod health
- Flask application displaying Hello, World!

## Infrastructure Cleanup

AWS resources can generate charges while running.

Terraform-managed infrastructure should only be destroyed when the project is complete and cleanup is explicitly authorized.

No infrastructure cleanup has been performed as part of this documentation update.

## Project Outcome

Successfully implemented and verified an automated CI/CD pipeline that:

- Retrieves application source code from GitHub
- Builds a Docker container image
- Pushes the image to Amazon ECR
- Deploys the image to Amazon EKS using Helm
- Verifies that the application is running successfully

The successful Jenkins Build #11 and Helm revision 5 demonstrate the completed core deployment workflow.

## Author

Dwayne Bulls

Project: DevOps Tech Challenge 2

Repository: Private GitHub repository shared with the assigned mentor.
