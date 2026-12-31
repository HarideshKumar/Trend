**Trend – React Application Deployment Using DevOps and CI/CD**

**1. Project Overview**

The Trend project focuses on deploying a React-based web application into a production-oriented cloud environment by implementing DevOps practices and Continuous Integration and Continuous Deployment (CI/CD) automation.

The application is containerized using Docker and deployed on Amazon Elastic Kubernetes Service (Amazon EKS). Jenkins is used to automate the CI/CD pipeline, GitHub is used for source code management, and Docker Hub is used as the container image registry.

Terraform is used for Infrastructure as Code (IaC) to provision AWS infrastructure. Prometheus and Grafana are integrated to monitor Kubernetes cluster resources and visualize metrics.

This project demonstrates an end-to-end DevOps implementation covering source code management, infrastructure provisioning, application containerization, automated deployment, Kubernetes orchestration, and monitoring.

**2. Project Objectives**

The primary objectives of this project are:

- Deploy a React application on AWS cloud infrastructure.
- Implement a CI/CD pipeline using Jenkins.
- Automate application build and deployment processes.
- Containerize the application using Docker.
- Store and manage Docker images using Docker Hub.
- Deploy and manage application containers using Kubernetes.
- Use Amazon EKS for managed Kubernetes orchestration.
- Provision AWS infrastructure using Terraform.
- Expose the application using a Kubernetes LoadBalancer Service.
- Implement monitoring using Prometheus and Grafana.
- Integrate GitHub with Jenkins for automated pipeline execution.
- Follow DevOps best practices for application deployment and infrastructure management.

**3. Technologies Used**

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure and hosting |
| Amazon EC2 | Jenkins server and DevOps environment |
| Amazon EKS | Managed Kubernetes cluster |
| AWS Load Balancer | External access to the application |
| Terraform | Infrastructure as Code |
| Jenkins | CI/CD automation |
| Git | Version control |
| GitHub | Source code repository |
| Docker | Application containerization |
| Docker Hub | Container image registry |
| Kubernetes | Container orchestration |
| Nginx | Web server for serving React application |
| Prometheus | Metrics collection and monitoring |
| Grafana | Monitoring dashboards and visualization |
| Helm | Deployment of monitoring components |
| Linux / Ubuntu | Server operating system |
| YAML | Kubernetes configuration and pipeline configuration |

**4. Project Architecture**

**4.1 End-to-End CI/CD Architecture**

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Webhook]
    C --> D[Jenkins CI/CD Pipeline]
    D --> E[Build React Application]
    E --> F[Docker Image Build]
    F --> G[Docker Hub]
    G --> H[Amazon EKS]
    H --> I[Kubernetes Deployment]
    I --> J[Kubernetes Pods]
    J --> K[Kubernetes Service]
    K --> L[AWS LoadBalancer]
    L --> M[React Application in Browser]
```

**4.2 Infrastructure Architecture**

```mermaid
flowchart TD
    A[AWS Cloud - ap-south-2] --> B[EC2 Jenkins Server]
    A --> C[Amazon EKS Cluster]
    C --> D[Worker Nodes]
    D --> E[Application Pods]
    E --> F[React Application]
    F --> G[Kubernetes LoadBalancer Service]
    G --> H[External User]
```

**4.3 Monitoring Architecture**

```mermaid
flowchart TD
    A[Amazon EKS Cluster] --> B[Prometheus]
    B --> C[Metrics Collection]
    C --> D[Grafana]
    D --> E[Kubernetes Dashboards]
    E --> F[Cluster Monitoring]
```

**5. Complete DevOps Workflow**

The project follows the below workflow:

**Step 1 – Source Code Management**

- React application source code is maintained in GitHub.
- Git is used to manage source code changes.
- Jenkins retrieves the latest code from GitHub.

**Step 2 – CI/CD Pipeline Trigger**

- Jenkins is configured with a pipeline job.
- GitHub webhook integration is configured.
- When a code change is pushed to GitHub, Jenkins automatically triggers the pipeline.

**Step 3 – Application Build**

- Jenkins retrieves the source code.
- The React application build files are prepared.
- The application build output is used for Docker image creation.

**Step 4 – Docker Image Creation**

- Jenkins uses the Dockerfile to build the application image.
- Nginx is used to serve the React application.
- The image is tagged with the Docker Hub repository name.

**Step 5 – Docker Hub Push**

- Jenkins authenticates with Docker Hub.
- The Docker image is pushed to Docker Hub.
- The image becomes available for deployment to Kubernetes.

**Step 6 – Kubernetes Deployment**

- Jenkins executes the Kubernetes deployment steps.
- Kubernetes Deployment creates application pods.
- Kubernetes Service exposes the application.

**Step 7 – Application Access**

- The Kubernetes Service uses LoadBalancer type.
- AWS provisions an external load balancer.
- Users can access the application through the load balancer endpoint.

### Step 8 – Monitoring

- Prometheus collects Kubernetes metrics.
- Grafana displays metrics using dashboards.
- Cluster resources and monitoring targets are validated.

**6. GitHub Repository**

**Repository Details**

**GitHub Repository:**  
https://github.com/HarideshKumar/Trend

**Branch:** `main`

GitHub is used for source code management and maintaining the DevOps configuration files.

**Repository Structure**

```text
Trend/
│
├── dist/
│
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── .dockerignore
├── .gitignore
├── Dockerfile
├── Jenkinsfile
├── nginx.conf
├── package-lock.json
└── README.md
```

**File Descriptions**

| File / Directory | Description |
|---|---|
| `dist/` | Contains the React application build output |
| `k8s/deployment.yaml` | Defines the Kubernetes application deployment |
| `k8s/service.yaml` | Defines the Kubernetes service for application access |
| `terraform/main.tf` | Defines Terraform-managed infrastructure resources |
| `terraform/provider.tf` | Configures the AWS provider |
| `terraform/variables.tf` | Defines infrastructure input variables |
| `terraform/outputs.tf` | Defines Terraform output values |
| `.terraform.lock.hcl` | Locks Terraform provider versions |
| `.dockerignore` | Excludes unnecessary files from the Docker build context |
| `.gitignore` | Excludes unnecessary files from Git |
| `Dockerfile` | Defines the Docker image build process |
| `Jenkinsfile` | Defines the Jenkins CI/CD pipeline |
| `nginx.conf` | Configures Nginx to serve the React application |
| `package-lock.json` | Maintains the Node.js dependency lock information |
| `README.md` | Project documentation |

**7. AWS Infrastructure Provisioning Using Terraform**

Terraform is used to provision and manage AWS infrastructure using configuration files.

**Terraform Workflow**

```mermaid
flowchart LR
    A[Terraform Configuration] --> B[terraform init]
    B --> C[terraform validate]
    C --> D[terraform plan]
    D --> E[terraform apply]
    E --> F[AWS Infrastructure]
```

**Terraform Configuration Files**

The Terraform configuration is maintained in the `terraform/` directory.

**Terraform Commands**

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the infrastructure plan:

```bash
terraform plan
```

Provision the infrastructure:

```bash
terraform apply
```

Display Terraform outputs:

```bash
terraform output
```

Destroy Terraform-managed infrastructure after project completion:

```bash
terraform destroy
```

**Important:** Terraform destroy should only be executed after reviewing the resources listed in the plan and confirming that they belong exclusively to this project.

**Infrastructure Components**

The project used Terraform to manage the EC2 infrastructure for the DevOps environment.

Amazon EKS and associated resources were also used for Kubernetes deployment. Terraform management should only be claimed for resources actually defined in the Terraform configuration.

---

**8. Jenkins CI/CD Pipeline**

Jenkins is used to automate the application build, Docker image creation, image publishing, and Kubernetes deployment.

**Jenkins Pipeline Flow**

```mermaid
flowchart TD
    A[GitHub Repository] --> B[Jenkins Pipeline Job]
    B --> C[Checkout Source Code]
    C --> D[Build Docker Image]
    D --> E[Docker Hub Login]
    E --> F[Push Docker Image]
    F --> G[Configure Kubernetes Access]
    G --> H[Apply Kubernetes Manifests]
    H --> I[Deployment Validation]
```

**Jenkins Job Details**

| Parameter | Value |
|---|---|
| Jenkins Job | `Trendify-CI-CD` |
| Source Code | GitHub |
| Pipeline Definition | Jenkinsfile |
| Docker Registry | Docker Hub |
| Deployment Platform | Amazon EKS |
| Kubernetes Manifests | `k8s/deployment.yaml`, `k8s/service.yaml` |

**Jenkins Pipeline Stages**

**1. Source Code Checkout**

Jenkins retrieves the latest source code from the GitHub repository.

**2. Docker Image Build**

The Docker image is created using the Dockerfile.

**3. Docker Hub Authentication**

Jenkins authenticates with Docker Hub using configured credentials.

**4. Docker Image Push**

The Docker image is pushed to the Docker Hub repository.

**5. Kubernetes Deployment**

Jenkins applies the Kubernetes Deployment and Service manifests.

**6. Deployment Verification**

The Kubernetes resources are verified to confirm that the application deployment is successful.

**GitHub Webhook Integration**

GitHub webhook integration is configured to trigger the Jenkins pipeline automatically when code changes are pushed to the repository.

This reduces manual pipeline execution and supports continuous integration.

**9. Docker Containerization**

Docker is used to package the React application into a container image.

**Dockerfile**

The project uses Nginx Alpine as the web server image.

The Dockerfile performs the following operations:

- Uses Nginx Alpine as the base image.
- Copies Nginx configuration.
- Copies React build output into the Nginx web directory.
- Exposes the application container port.
- Starts the Nginx service.

**Docker Image Details**

| Parameter | Value |
|---|---|
| Docker Hub Username | `harideshkumar` |
| Image Repository | `trend-app` |
| Image Tag | `latest` |
| Complete Image Name | `harideshkumar/trend-app:latest` |
| Web Server | Nginx Alpine |

**Docker Commands**

Build the Docker image:

```bash
docker build -t harideshkumar/trend-app:latest .
```

Verify the image:

```bash
docker images
```

Login to Docker Hub:

```bash
docker login
```

Push the image:

```bash
docker push harideshkumar/trend-app:latest
```

**Docker Hub Repository**

https://hub.docker.com/r/harideshkumar/trend-app

---

**10. Kubernetes Deployment on Amazon EKS**

Amazon EKS is used to deploy and manage the application containers using Kubernetes.

**Kubernetes Components**

| Component | Purpose |
|---|---|
| EKS Cluster | Managed Kubernetes control plane |
| Worker Nodes | Run Kubernetes workloads |
| Deployment | Manages application pods |
| Pods | Run the React application container |
| Service | Exposes the application |
| LoadBalancer | Provides external application access |

**Kubernetes Deployment Workflow**

```mermaid
flowchart TD
    A[Docker Image in Docker Hub] --> B[Kubernetes Deployment]
    B --> C[Application Pods]
    C --> D[Kubernetes Service]
    D --> E[AWS LoadBalancer]
    E --> F[External Application Access]
```

**Deployment Manifest**

The Kubernetes Deployment manifest is maintained in:

```text
k8s/deployment.yaml
```

It defines:

- Application deployment name.
- Replica configuration.
- Docker image.
- Container port.
- Pod configuration.

**Service Manifest**

The Kubernetes Service manifest is maintained in:

```text
k8s/service.yaml
```

It defines:

- Service name.
- Service type.
- Service port.
- Target container port.
- Pod selector.

**Application Port Configuration**

| Configuration | Port |
|---|---:|
| React application container | 3000 |
| Kubernetes Service external port | 80 |
| Service target port | 3000 |

The application is exposed through a Kubernetes LoadBalancer Service.

**Kubernetes Deployment Commands**

Configure Kubernetes access:

```bash
aws eks update-kubeconfig --region ap-south-2 --name trend-eks-cluster
```

Apply the deployment:

```bash
kubectl apply -f k8s/deployment.yaml
```

Apply the service:

```bash
kubectl apply -f k8s/service.yaml
```

Verify the deployment:

```bash
kubectl get deployments
```

Verify pods:

```bash
kubectl get pods
```

Verify services:

```bash
kubectl get services
```

Verify nodes:

```bash
kubectl get nodes
```

Verify application deployment status:

```bash
kubectl rollout status deployment/trend-deployment
```

**Application Access Through AWS LoadBalancer**

The Kubernetes Service is configured with LoadBalancer type.

AWS provisions a load balancer to expose the application externally.

**Application Access Flow**

```text
User Browser
     |
     v
AWS LoadBalancer
     |
     v
Kubernetes Service
     |
     v
Application Pod
     |
     v
React Application served by Nginx
```

**Verification**

The LoadBalancer endpoint can be retrieved using:

```bash
kubectl get svc trend-service
```

The external endpoint is displayed in the `EXTERNAL-IP` column.

The application can be accessed using the load balancer DNS endpoint and the appropriate service port.

**Deployment status:** The application was deployed and validated during the project implementation. The AWS resources have subsequently been deleted as part of project cleanup, so the endpoint is no longer active.

**12. Monitoring Using Prometheus and Grafana**

Prometheus and Grafana are used to monitor the Kubernetes cluster and visualize metrics.

**Prometheus**

Prometheus is responsible for collecting metrics from Kubernetes resources and monitoring targets.

Monitoring activities include:

- Kubernetes cluster metrics collection.
- Node monitoring.
- Pod monitoring.
- Monitoring target validation.
- Metrics querying.

**Grafana**

Grafana is used to visualize the metrics collected by Prometheus.

Monitoring activities include:

- Kubernetes dashboard visualization.
- Node resource monitoring.
- Pod metrics visualization.
- Cluster performance monitoring.
- Dashboard-based observability.

**Monitoring Architecture**

```mermaid
flowchart TD
    A[Kubernetes Cluster] --> B[Metrics Exporters]
    B --> C[Prometheus]
    C --> D[Grafana]
    D --> E[Monitoring Dashboards]
```

**Monitoring Deployment Using Helm**

The monitoring stack was deployed using Helm.

Typical Helm workflow:

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
```

Update the Helm repository:

```bash
helm repo update
```

Create the monitoring namespace:

```bash
kubectl create namespace monitoring
```

Install the monitoring stack:

```bash
helm install monitoring prometheus-community/kube-prometheus-stack -n monitoring
```

Verify monitoring resources:

```bash
kubectl get pods -n monitoring
```

Verify services:

```bash
kubectl get svc -n monitoring
```

Verify Helm release:

```bash
helm list -n monitoring
```

**Note:** These are standard installation commands for the monitoring stack. The monitoring components were installed and validated during the project; they were later removed during AWS cleanup.

**13. Project Implementation Summary**

| Phase | Implementation | Result |
|---|---|---|
| Source Code Management | GitHub repository | Source code maintained |
| Infrastructure | Terraform and AWS | Infrastructure provisioned |
| CI/CD | Jenkins Pipeline | Build and deployment automation |
| Containerization | Docker | Application container image created |
| Image Registry | Docker Hub | Image published |
| Orchestration | Amazon EKS | Application deployed |
| Application Access | Kubernetes LoadBalancer | External application access validated |
| Monitoring | Prometheus | Metrics collection |
| Visualization | Grafana | Monitoring dashboards validated |
| Cleanup | AWS resource cleanup | Project resources removed after validation |

**14. Troubleshooting and Issues Resolved**

| Issue | Possible Cause | Resolution |
|---|---|---|
| Jenkins pipeline failure | Incorrect pipeline configuration | Reviewed and corrected Jenkinsfile |
| Docker image push failure | Docker Hub authentication issue | Configured valid Docker Hub credentials |
| Kubernetes deployment failure | Kubernetes manifest configuration issue | Reviewed Deployment and Service YAML |
| Application not accessible | LoadBalancer or Service configuration issue | Verified Kubernetes Service and external endpoint |
| Pods not running | Image, resource, or configuration issue | Checked pod status and logs |
| Jenkins unable to deploy to EKS | Kubernetes authentication or access permissions | Configured and validated cluster access |
| Prometheus targets unavailable | Monitoring configuration or resource issue | Checked Prometheus target status |
| Grafana dashboard access issue | Service access or authentication issue | Verified Grafana service and login |
| AWS charges after project completion | Active cloud resources | Reviewed and removed project resources |

**15. DevOps Best Practices Followed**

- Used GitHub for source code version control.
- Automated build and deployment through Jenkins.
- Used Docker for application containerization.
- Used Kubernetes for container orchestration.
- Used Terraform for Infrastructure as Code.
- Used Docker Hub as a container image registry.
- Used Prometheus for metrics collection.
- Used Grafana for metrics visualization.
- Used Kubernetes manifests for deployment configuration.
- Used GitHub webhook integration for automated pipeline triggers.
- Reviewed AWS resources after project completion to reduce unnecessary cloud charges.

**Security Considerations**

- Jenkins credentials should be stored in Jenkins Credentials Manager.
- Docker Hub access tokens should not be committed to GitHub.
- AWS access should follow least-privilege IAM principles.
- Kubernetes access should be restricted to authorized users and roles.
- Sensitive information should not be exposed in README files or screenshots.

**16. Project Outcome**

Successfully implemented an end-to-end DevOps workflow for deploying a React application using AWS, Jenkins, Docker, Kubernetes, Terraform, Prometheus, and Grafana.

The project provided practical experience in:

- Cloud infrastructure provisioning.
- Infrastructure as Code.
- CI/CD pipeline automation.
- Docker image creation and publishing.
- Kubernetes application deployment.
- Amazon EKS cluster management.
- Application exposure through LoadBalancer.
- Monitoring and observability.
- GitHub webhook integration.
- AWS infrastructure cleanup and cost management.

The project demonstrates the implementation of a complete DevOps deployment workflow from source code management to application deployment and monitoring.

**17. Project Repository Links**

**GitHub Repository**

https://github.com/HarideshKumar/Trend

**Docker Hub Repository**

https://hub.docker.com/r/harideshkumar/trend-app

**18. Screenshots and Evidence**

The following screenshots were captured during project implementation:

1. GitHub repository structure.
2. Terraform configuration files.
3. Jenkins dashboard.
4. Jenkins pipeline execution.
5. Jenkins successful build output.
6. Docker image in Docker Hub.
7. Amazon EKS cluster.
8. Kubernetes worker nodes.
9. Kubernetes deployment and pods.
10. Kubernetes LoadBalancer Service.
11. React application running in browser.
12. Prometheus targets page.
13. Grafana dashboard.
14. Kubernetes monitoring metrics.
15. AWS resource cleanup verification.

Project screenshots and deployment evidence are included in the final project report.

**19. Conclusion**

This project successfully demonstrates the practical implementation of DevOps principles for deploying a React application in an AWS cloud environment.

By integrating GitHub, Jenkins, Docker, Amazon EKS, Terraform, Prometheus, and Grafana, the project establishes an automated workflow for application build, containerization, deployment, and monitoring.

The implementation improved understanding of CI/CD automation, Infrastructure as Code, container orchestration, cloud infrastructure management, and monitoring practices used in real-world DevOps environments.

The project resources were removed after the implementation and validation activities were completed.
