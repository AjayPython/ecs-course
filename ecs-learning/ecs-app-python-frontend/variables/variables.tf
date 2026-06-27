variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "Existing ECS cluster name"
  type        = string
  default     = "ecs-control-reg"
}

variable "docker_image" {
  description = "Docker image for frontend task. Replace this with your ECR image URI."
  type        = string
  default     = "REPLACE_WITH_ACCOUNT_ID.dkr.ecr.ap-south-1.amazonaws.com/python-ui:latest"
}

variable "subnet_ids" {
  description = "Subnets where ECS task will run"
  type        = list(string)
  default     = ["subnet-0ebaa03c5250f642d"]
}

variable "ecs_task_security_group_id" {
  description = "Security group ID created in ecs-app-controller output"
  type        = string
}

variable "target_group_arn" {
  description = "Target group ARN created in ecs-app-controller output"
  type        = string
}

variable "container_port" {
  description = "Python Flask app port"
  type        = number
  default     = 5000
}

variable "desired_count" {
  description = "Number of running ECS tasks"
  type        = number
  default     = 1
}
