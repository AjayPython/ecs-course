output "ecs_cluster_name" {
  value = aws_ecs_cluster.this.name
}

output "ecs_cluster_arn" {
  value = aws_ecs_cluster.this.arn
}

output "alb_dns_name" {
  value = aws_lb.app.dns_name
}

output "target_group_arn" {
  value = aws_lb_target_group.frontend.arn
}

output "ecs_task_security_group_id" {
  value = aws_security_group.ecs_task_sg.id
}

output "public_subnet_ids" {
  value = var.public_subnet_ids
}
