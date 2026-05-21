# Payday Infrastructure — Terraform EKS Deployment

## Background
Payday is a fintech startup building a lightweight payments API and dashboard for small merchants. The engineering team ships features weekly but has struggled with:

- Frequent deployment failures  
- Inconsistent environments  
- Slow rollback procedures  
- Errors reaching production, causing customer friction and regulatory headaches  

Leadership wants an automated, reliable, and observable delivery platform so engineering can ship frequently with confidence. Kubernetes on AWS EKS was chosen as the target runtime to consolidate services and scale efficiently.

Below are the steps for setting up a Kubernetes runtime to consolidate services and scale efficiently. This repo provisions the AWS infrastructure (VPC + EKS) that underpins that runtime.


## Overview
This repository provisions a complete AWS infrastructure using Terraform, including:

- Bootstrap: Creates the S3 bucket for remote state management.

- VPC: Configures networking with public/private subnets, Internet Gateway, NAT Gateway, and route tables.

- EKS Cluster: Deploys an Amazon EKS cluster with managed node groups (on-demand + spot), IAM roles, and security groups.

The setup is modular, environment‑aware, and designed for scalability.


### Folder Structure

```bash
Payday-infra/
├── bootstrap/                # Bootstraps remote backend (S3 bucket)
│   ├── main.tf               # Creates S3 bucket for tfstate
│   ├── outputs.tf            # Exposes bucket name
│   ├── providers.tf          # AWS provider + version
│   └── variables.tf          # Region + bucket variables

└── payday/                   # Root infrastructure (VPC + EKS)
    ├── modules/
    │   ├── vpc/              # VPC, subnets, IGW, NAT, route tables
    │   │   ├── main.tf       # VPC + subnets + gateways + route tables
    │   │   ├── outputs.tf    # Exposes VPC and subnet IDs
    │   │   └── variables.tf  # CIDR blocks, AZs, environment variables
    │   └── eks-cluster/      # EKS cluster, IAM roles, node groups
    │       ├── main.tf       # EKS cluster + node groups
    │       ├── iam.tf        # IAM roles and policies for EKS
    │       ├── outputs.tf    # Exposes cluster info (endpoint, SGs, etc.)
    │       └── variables.tf  # Cluster name, version, instance types
    │
    ├── providers.tf          # AWS provider + backend (S3 remote state)
    ├── main.tf               # Calls VPC + EKS modules
    ├── variables.tf          # Root variables
    └── outputs.tf            # Root outputs

README.md                     # Project documentation
.gitignore                    # Ignore Terraform state files
```


### Prerequisites
Terraform >= 1.5

AWS CLI configured with credentials

kubectl installed


### Usage
1. Bootstrap Backend
Provision the S3 bucket for Terraform state:

```bash
cd payday-infra/bootstrap
terraform init
terraform plan
terraform apply
```

2. Deploy Infrastructure
Move to the payday root folder:

```bash
cd ../payday
terraform init
terraform plan
terraform apply
```
This will create:

- VPC with public/private subnets

- Internet Gateway + NAT Gateway

- EKS cluster with managed node groups

- IAM roles and security groups


### Outputs
After apply, Terraform will print:

- vpc_id

- public_subnet_ids

- private_subnet_ids

- cluster_id

- cluster_endpoint

- cluster_certificate_authority_data

- node_security_group_id


### Next Steps — Connect with kubectl
Update kubeconfig:

```bash
aws eks --region us-east-1 update-kubeconfig --name payday-eks
```


### Verify cluster connection:

```bash
kubectl get nodes
kubectl get svc
```

### Deploy workloads

```bash
kubectl apply -f <your-manifest>.yaml
```

## Summary
We now have a stable, reusable Kubernetes runtime on AWS EKS.  
It supports secure deployments, observability, autoscaling, and disaster recovery, enabling Payday engineers to ship features frequently with confidence.
