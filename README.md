# EKS Terraform Cluster

Provisions an Amazon EKS cluster across three environments (dev, test, prod) using Terraform, with a reusable module structure and remote state in S3.

## Structure

- `modules/vpc` — VPC, public/private subnets, NAT Gateway, route tables
- `modules/eks` — EKS cluster, IAM roles, managed node group
- `envs/dev`, `envs/test`, `envs/prod` — environment-specific configuration and state backend

## Requirements

- Terraform >= 1.5.0
- AWS CLI configured with credentials
- An existing S3 bucket per environment for state storage
- A DynamoDB table named `terraform-locks` for state locking

## Usage

```bash
cd envs/dev
terraform init
terraform plan
terraform apply
```

Repeat for `envs/test` and `envs/prod`, each with its own state and sizing.

## Configure kubectl after apply

```bash
terraform output configure_kubectl
```
Run the printed command to point `kubectl` at the new cluster.