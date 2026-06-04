output "log_group_arn" {
  description = "ARN of the CloudWatch log group"
  value       = module.log_group.arn
}

output "log_group_name" {
  description = "Name of the CloudWatch log group"
  value       = module.log_group.name
}

output "role_arn" {
  description = "ARN of the IAM role for API Gateway logging"
  value       = module.iam_role.arn
}
