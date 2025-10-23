# ECS Fargate with ALB Terraform Project

This Terraform project creates an ECS Fargate service with an Application Load Balancer (ALB) following AWS best practices.

## Architecture

- **VPC**: Custom VPC with public and private subnets across 2 AZs
- **ALB**: Application Load Balancer in public subnets
- **ECS**: Fargate tasks running in private subnets
- **Security**: Proper security groups and IAM roles
- **Networking**: NAT Gateways for outbound internet access from private subnets

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.0 installed

## Usage

1. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` with your desired values

3. Initialize Terraform:
   ```bash
   terraform init
   ```

4. Plan the deployment:
   ```bash
   terraform plan
   ```

5. Apply the configuration:
   ```bash
   terraform apply
   ```

## Outputs

- `alb_dns_name`: DNS name of the load balancer
- `vpc_id`: ID of the created VPC
- `ecs_cluster_name`: Name of the ECS cluster
- `ecs_service_name`: Name of the ECS service

## Cleanup

To destroy all resources:
```bash
terraform destroy
```

## Module Structure

- `modules/vpc/`: VPC, subnets, NAT gateways, routing
- `modules/alb/`: Application Load Balancer and target groups
- `modules/ecs/`: ECS cluster, service, task definition, and IAM roles