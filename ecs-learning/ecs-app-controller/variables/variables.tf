variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
  default     = "vpc-0c1bae0ba6f0b839b"
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for ALB and ECS tasks. Use at least 2 subnets in 2 AZs for production ALB. For learning, one subnet is shown."
  type        = list(string)
  default     = ["subnet-0ebaa03c5250f642d"]
}

variable "app_port" {
  description = "Container application port"
  type        = number
  default     = 5000
}
