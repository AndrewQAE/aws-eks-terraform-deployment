# AWS EKS Deployment: Manual & Terraform Automation

This project demonstrates provisioning an Amazon Elastic Kubernetes Service (EKS) cluster and deploying a containerized Nginx application using two approaches:

1. **Manual Provisioning** via the AWS Management Console and `kubectl`.
2. **Infrastructure as Code (IaC)** using Terraform with an Amazon S3 remote state backend.

---

## Project Structure

```text
eks-deployment-project/
├── kubernetes/
│   ├── deployment.yaml    # Nginx Deployment manifest (3 replicas)
│   └── service.yaml       # AWS LoadBalancer Service manifest
├── terraform/
│   ├── iam.tf             # IAM roles and policies for EKS cluster & worker nodes
│   ├── main.tf            # EKS cluster and managed node group resources
│   ├── provider.tf        # AWS provider configuration and S3 remote backend
│   └── variable.tf        # VPC, subnet, and availability zone variables
├── .gitignore
└── README.md
```

---

## Prerequisites

- **AWS Account** with permissions to manage EKS, EC2, IAM, VPC, and S3
- **AWS CLI** configured (`aws configure`)
- **`kubectl`** (`v1.31+`)
- **Terraform** (`v1.5+`)

---

## Phase 1: Manual EKS Cluster Setup

1. **Create Cluster Control Plane:**
   - Navigate to **Amazon EKS** in the AWS Console (`eu-west-2`) and create a cluster (`Custom configuration`, EKS Auto Mode disabled).
   - Attach a dedicated EKS Cluster IAM role (`AmazonEKSClusterPolicy`).
2. **Provision Worker Nodes:**
   - Under the cluster's **Compute** tab, add a managed Node Group with an EC2 Node IAM role (`AmazonEKSWorkerNodePolicy`, `AmazonEKS_CNI_Policy`, `AmazonEC2ContainerRegistryReadOnly`).
3. **Connect & Deploy Workload:**
   ```bash
   aws eks update-kubeconfig --region eu-west-2 --name <manual-cluster-name>
   kubectl apply -f kubernetes/
   kubectl get nodes
   kubectl get pods
   kubectl get svc nginx-service
   ```
4. **Clean Up Manual Resources:**
   ```bash
   kubectl delete -f kubernetes/
   ```
   _(Delete the Node Group and EKS Cluster in the AWS Console before running Terraform)._

---

## Phase 2: Automated EKS Deployment with Terraform

1. **Configure Variables & Backend:**
   - Update `terraform/variable.tf` with your target VPC ID and public Subnet IDs across at least two Availability Zones.
   - Ensure your S3 state bucket (`andrew-terraform-states`) exists in `eu-west-2`.
2. **Initialize & Provision Infrastructure:**
   ```bash
   cd terraform
   terraform init
   terraform plan
   terraform apply --auto-approve
   ```
3. **Connect & Verify Application:**
   ```bash
   aws eks update-kubeconfig --region eu-west-2 --name andrew-eks-cluster
   kubectl get nodes
   kubectl apply -f ../kubernetes/
   kubectl get pods
   ```
4. **Destroy Infrastructure:**
   ```bash
   kubectl delete -f ../kubernetes/
   terraform destroy --auto-approve
   ```
