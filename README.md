# Tech Challenge 2 â€” AWS EKS Application Deployment with Jenkins CI/CD and Argo CD GitOps

## Project Overview

This project demonstrates the deployment of a containerized Python Flask web application to Amazon Elastic Kubernetes Service (EKS), using Docker, Terraform, Kubernetes, Helm, Jenkins, Amazon ECR, GitHub, and Argo CD.

The project began with a traditional Jenkins CI/CD pipeline that built Docker images, pushed them to Amazon ECR, and deployed the application using Helm.

It was then expanded into a GitOps workflow where Jenkins updates the desired application image version in GitHub, and Argo CD synchronizes that configuration to Amazon EKS.

**Project Status:** Core CI/CD and GitOps deployment workflows successfully implemented and verified.

**Verified Jenkins Build:** #14
**Verified Docker Image:** `build-14`
**Argo CD Status:** Synced and Healthy
**Kubernetes Pod:** Running, 1/1 Ready
**External Application Test:** HTTP 200 OK

## Technologies Used

- **Python Flask:** Web application development
- **Gunicorn:** Python application server
- **Docker:** Application containerization
- **Amazon ECR:** Docker image registry
- **Terraform:** Infrastructure as Code
- **Amazon EKS:** Managed Kubernetes cluster
- **Kubernetes:** Container orchestration
- **Helm:** Kubernetes application packaging and configuration
- **Jenkins:** Continuous integration and automated image publishing
- **Argo CD:** GitOps continuous delivery
- **Git and GitHub:** Source control and desired deployment configuration
- **AWS Application Load Balancer:** External application access
- **PowerShell:** Windows-based command-line automation
- **AWS CLI:** AWS resource management
- **kubectl:** Kubernetes cluster management

## Project Objectives

### Completed

1. Develop a Python Flask application.
2. Containerize the application using Docker.
3. Build and test the Docker image locally.
4. Create an Amazon ECR repository.
5. Push Docker images to Amazon ECR.
6. Provision an Amazon EKS cluster using Terraform.
7. Configure and verify two Kubernetes worker nodes.
8. Deploy the Flask application using Helm.
9. Configure Kubernetes liveness and readiness probes.
10. Configure a Windows Jenkins build agent.
11. Implement and test a Jenkins CI/CD pipeline.
12. Automate Docker image builds and Amazon ECR pushes.
13. Deploy the application through a traditional Helm-based pipeline.
14. Configure an AWS Application Load Balancer.
15. Configure Argo CD to monitor the GitHub Helm configuration.
16. Update the Helm image tag automatically through Jenkins.
17. Synchronize the updated configuration to Amazon EKS using Argo CD.
18. Verify Kubernetes Deployment and Pod health.
19. Verify the Flask application's HTTP response.
20. Access the application through the AWS Load Balancer in Chrome.

### Additional Enhancements

- Verify Horizontal Pod Autoscaling behavior under load.
- Evaluate Kubernetes worker node autoscaling.
- Add monitoring and observability.
- Configure HTTPS for secure external access.
- Explore additional automated testing and deployment controls.

## Project Structure

```text
tech-challenge-2-eks-jenkins/
|-- app/               Python Flask application
|-- docker/            Dockerfile and container configuration
|-- terraform/         AWS infrastructure configuration
|-- helm/              Helm chart, values, and ingress configuration
|-- jenkins/           Jenkins pipeline configuration
|-- docs/              Project documentation and evidence
|-- .gitignore         Git exclusions
|-- README.md          Project documentation
```

## Flask Application

The application is a lightweight Python Flask web server.

When accessed successfully, it responds with:

```text
Hello, World!
```

The application runs inside a Docker container using Gunicorn and listens on port `5000`.

## Docker Containerization

Docker configuration is stored in:

`docker/Dockerfile`

Build the application image locally:

```powershell
docker build -t flask-eks-app:v1 -f docker/Dockerfile .
```

Run the container locally:

```powershell
docker run -d --name flask-eks-container -p 5000:5000 flask-eks-app:v1
```

The application can then be accessed locally at:

`http://127.0.0.1:5000/`

Docker provides a consistent runtime environment for the application across development, Jenkins, and Kubernetes.

## Amazon ECR

Amazon Elastic Container Registry stores the Docker images produced by Jenkins.

**AWS Region:** `us-east-2`

**ECR Repository:** `flask-eks-app`

Images are tagged using Jenkins build numbers, allowing individual application versions to be identified.

The successfully verified GitOps deployment uses:

```text
147885328585.dkr.ecr.us-east-2.amazonaws.com/flask-eks-app:build-14
```

Jenkins Build #14 successfully pushed this image to Amazon ECR.

## Terraform Infrastructure

Terraform was used to provision AWS infrastructure for the Kubernetes environment.

The infrastructure includes:

- Amazon EKS cluster
- Kubernetes worker nodes
- Supporting AWS networking and IAM resources

**EKS Cluster:** `flask-eks-cluster`

**AWS Region:** `us-east-2`

Terraform configuration is maintained in:

`terraform/`

Cluster nodes can be inspected using:

```powershell
kubectl get nodes
```

Two worker nodes were previously verified in the Ready state.

## Kubernetes and Helm

The Flask application is deployed to Amazon EKS using a Helm chart.

**Helm Chart:** `helm/flask-app`

**Application Name:** `flask-app`

**Kubernetes Namespace:** `default`

The application configuration includes:

- Flask application Deployment
- Kubernetes ClusterIP Service
- Container port `5000`
- HTTP liveness and readiness probes
- Helm-managed image repository and tag
- Horizontal Pod Autoscaler configuration

The liveness and readiness probes were configured with a 10-second timeout and failure threshold of 5.

The Helm image tag is maintained in:

`helm/flask-app/values.yaml`

For the verified GitOps deployment:

```yaml
image:
  tag: "build-14"
```

The image repository is defined separately in the Helm values configuration.

### Previous Helm-Based Deployment

The original Jenkins pipeline deployed directly to Amazon EKS using a Helm upgrade.

An earlier successful deployment was recorded with:

```text
Release: flask-app
Revision: 5
Status: deployed
```

This demonstrated traditional CI/CD deployment before the GitOps workflow was implemented.

## Jenkins CI/CD Pipeline

Jenkins automates the application build and image publishing process.

**Jenkins Job:** `flask-eks-cicd`

**Pipeline File:** `jenkins/Jenkinsfile`

**Build Agent:** Windows Jenkins agent

### Current Pipeline Stages

1. **Checkout:** Retrieve the project source code from GitHub.
2. **Verify Agent:** Check Docker, AWS CLI, kubectl, Helm, and Git availability.
3. **Build Docker Image:** Build the Flask application image.
4. **Push Docker Image to Amazon ECR:** Authenticate, tag, and push the image.
5. **Update GitHub for GitOps:** Update the Helm image tag, commit the change, and push it to GitHub.

The current Jenkins pipeline does not directly execute the Kubernetes deployment.

Instead, Jenkins updates GitHub, allowing Argo CD to manage the deployment process.

### Successful Pipeline Execution

**Jenkins Build:** `#14`

**Result:** `SUCCESS`

**Image Tag:** `build-14`

**GitOps Commit:** `00a97ce`

The successful pipeline demonstrated automated image creation, Amazon ECR publishing, and GitHub deployment configuration updates.

## Argo CD GitOps Deployment

Argo CD was configured to manage the Flask application deployment using the Helm chart stored in GitHub.

**Argo CD Application:** `flask-app`

**Source:** GitHub repository, `main` branch

**Helm Chart Path:** `helm/flask-app`

**Destination Namespace:** `default`

**Synchronization Mode:** Manual

### GitOps Workflow

```text
Developer / GitHub Source Code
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
    Jenkins Updates GitHub
       Helm Image Tag
              |
              v
      Argo CD Detects Change
              |
              v
       Manual Synchronization
              |
              v
          Amazon EKS
              |
              v
        Flask Application
```

Amazon ECR stores the application image, while GitHub stores the desired deployment configuration.

Argo CD compares the GitHub configuration with the live Kubernetes resources and identifies differences.

### Verified GitOps Deployment

After Jenkins Build #14:

1. Jenkins pushed the `build-14` image to Amazon ECR.
2. Jenkins updated the Helm image tag in GitHub.
3. Argo CD detected the change and displayed `OutOfSync`.
4. Manual synchronization was initiated.
5. Argo CD reported `Sync OK`.
6. The application progressed to `Healthy`.
7. Kubernetes confirmed the updated `build-14` image.

**Final Argo CD Status:**

```text
Application: flask-app
Sync Status: Synced
Health Status: Healthy
Last Sync: Sync OK
```

This verified the separation between continuous integration and GitOps-based delivery.

## Application Testing and Verification

### Verify Kubernetes Nodes

```powershell
kubectl get nodes
```

Two Kubernetes worker nodes were previously verified in the Ready state.

### Verify Running Pods

```powershell
kubectl get pods -n default
```

Verified output following the GitOps deployment:

```text
NAME                         READY   STATUS    RESTARTS
flask-app-78c569646c-8z9f9   1/1     Running   0
```

### Verify the Deployment Image

```powershell
kubectl get deployment flask-app -n default -o jsonpath="{.spec.template.spec.containers[0].image}"
```

Verified output:

```text
147885328585.dkr.ecr.us-east-2.amazonaws.com/flask-eks-app:build-14
```

### Verify Flask Inside Kubernetes

```powershell
kubectl exec deployment/flask-app -n default -- python -c "import urllib.request; print(urllib.request.urlopen('http://127.0.0.1:5000').read().decode())"
```

Verified response:

```text
Hello, World!
```

This confirms that the Flask application successfully serves HTTP requests inside the Kubernetes environment.

## AWS Application Load Balancer

An AWS Application Load Balancer was configured to provide external access to the Flask application.

**Kubernetes Ingress:** `flask-app-ingress`

**Ingress Class:** `alb`

**HTTP Port:** `80`

Inspect the Ingress using:

```powershell
kubectl get ingress -n default
```

The verified AWS Load Balancer hostname was:

```text
k8s-default-flaskapp-45f3cc8d84-954296402.us-east-2.elb.amazonaws.com
```

### External HTTP Test

```powershell
curl.exe -i http://k8s-default-flaskapp-45f3cc8d84-954296402.us-east-2.elb.amazonaws.com
```

Verified response:

```text
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8
Server: gunicorn

Hello, World!
```

The application was also successfully opened in Chrome through the AWS Load Balancer.

**Note:** This demonstration uses HTTP. HTTPS with a valid TLS certificate would be recommended for production use.

The Load Balancer hostname is environment-specific and may change if the infrastructure is recreated.

## Autoscaling and Monitoring

The application currently uses one running Flask replica.

A Kubernetes Horizontal Pod Autoscaler has been configured for the Flask application.

The configuration includes:

- Minimum replicas: `1`
- Maximum replicas: `3`
- CPU utilization target: `70%`

The presence of the HPA configuration has been established, but scaling behavior under load has not yet been verified.

Worker node autoscaling and additional monitoring remain possible future enhancements.

## Security Considerations

Security practices and considerations for this project include:

- Avoid committing AWS access keys or other secrets to GitHub.
- Keep private SSH keys out of source control.
- Exclude Terraform state and sensitive variable files from Git.
- Use appropriate IAM permissions for AWS operations.
- Store GitHub authentication credentials in Jenkins Credentials.
- Use a repository-scoped GitHub token for GitOps write access.
- Avoid exposing credentials in pipeline logs.
- Restrict infrastructure and administrative access.
- Configure HTTPS before using the application for sensitive production traffic.

The project uses a private GitHub repository.

## Project Evidence

Project screenshots and supporting documentation can be maintained in the `docs/` directory.

Useful evidence includes:

- Jenkins Build #14 showing `Finished: SUCCESS`
- Successful Amazon ECR image push
- GitHub commit updating the Helm image tag
- Argo CD displaying `OutOfSync` before synchronization
- Argo CD displaying `Synced` and `Healthy`
- Kubernetes Deployment configured with `build-14`
- Kubernetes Pod showing `Running` and `1/1` Ready
- AWS Load Balancer returning HTTP 200 OK
- Chrome displaying `Hello, World!`

These artifacts demonstrate the full deployment process rather than only the final running application.

## Infrastructure and Cost Awareness

The AWS environment includes resources that may generate ongoing charges, including Amazon EKS, worker nodes, and the Application Load Balancer.

Resource usage and billing should be monitored during the project.

The infrastructure remains available for further verification and documentation.

## Challenges and Lessons Learned

### Jenkins Pipeline Troubleshooting

An earlier GitOps pipeline build encountered an image-tag detection error caused by differences between Groovy and PowerShell string handling.

The image build and Amazon ECR push succeeded, but the GitHub configuration update failed.

The pipeline was corrected to use a simpler PowerShell method for locating the Helm image tag.

Jenkins Build #14 then completed successfully.

### Understanding GitOps

The project demonstrated the difference between directly deploying an application and managing the desired deployment state through Git.

Jenkins handled building and publishing the application image.

GitHub stored the desired image version.

Argo CD detected the configuration change and synchronized it to Kubernetes after manual approval.

### Kubernetes Deployment Verification

The project reinforced the importance of verifying deployments at multiple levels:

- Jenkins pipeline execution
- Docker image availability
- GitHub configuration updates
- Argo CD synchronization
- Kubernetes Deployment configuration
- Pod readiness and health
- Application HTTP responses
- External Load Balancer access

A successful pipeline alone is not enough to prove an application is working. The application must also be tested after deployment.

## Project Outcome

Successfully built and verified a cloud-native application deployment workflow using Jenkins, Docker, Amazon ECR, GitHub, Argo CD, and Amazon EKS.

The completed workflow demonstrated:

- Automated Docker image creation
- Container image publishing to Amazon ECR
- Git-based application version management
- GitOps synchronization through Argo CD
- Kubernetes application deployment
- Healthy running application Pods
- External access through an AWS Application Load Balancer
- Successful HTTP responses from the deployed Flask application

**Final Verified Build:** Jenkins #14

**Final Verified Image:** `flask-eks-app:build-14`

**Argo CD:** Synced and Healthy

**Kubernetes:** Running, 1/1 Ready, zero restarts at verification

**External Application Response:** HTTP 200 OK â€” `Hello, World!`

This project provides practical experience with Infrastructure as Code, containerization, CI/CD automation, Kubernetes orchestration, GitOps deployment, troubleshooting, and cloud infrastructure verification.

## Author

Dwayne Bulls

**Project:** DevOps Tech Challenge 2

**Repository:** Private GitHub repository shared with the assigned mentor.
