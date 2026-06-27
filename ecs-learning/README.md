# ECS Python UI Learning Project

Folders:

1. `python-ui` - Flask frontend app and Dockerfile
2. `ecs-app-controller` - ECS cluster + ALB + target group + security groups
3. `ecs-app-python-frontend` - ECS service + task definition for Python frontend

Default AWS region: `ap-south-1`.

Existing VPC: `vpc-0c1bae0ba6f0b839b`
Existing subnet: `subnet-0ebaa03c5250f642d`

Important: A production ALB usually needs at least two public subnets in different Availability Zones. This project uses your one provided subnet for learning. If AWS rejects ALB creation, add one more public subnet in another AZ to `public_subnet_ids`.
