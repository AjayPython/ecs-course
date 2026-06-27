# ecs-app-python-frontend

Creates:
- ECS task definition: `frontend`
- ECS service: `frontend`
- CloudWatch log group
- Task execution IAM role

Run after `ecs-app-controller` is applied.

```bash
terraform init
terraform plan
terraform apply
```
