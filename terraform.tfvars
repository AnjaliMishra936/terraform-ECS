aws_region = "eu-west-3"
vpc_cidr   = "10.1.0.0/16"  # Different CIDR to avoid conflicts

availability_zones = ["eu-west-3a", "eu-west-3b"]

public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnet_cidrs = ["10.1.10.0/24", "10.1.20.0/24"]

app_name      = "ecs-fargate-app"  # Unique name
app_image     = "nginx:latest"
app_port      = 80
desired_count = 2

common_tags = {
  Environment = "dev"
  Project     = "ecs-fargate-new"
  Owner       = "DevOps Team"
}