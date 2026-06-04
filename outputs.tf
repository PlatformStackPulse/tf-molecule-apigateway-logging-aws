output "log_group_arn" {
  description = "ARN of the CloudWatch log group"
  value       = try(aws_cloudwatch_log_group.api_logs[0].arn, "")
}

output "log_group_name" {
  description = "Name of the CloudWatch log group"
  value       = try(aws_cloudwatch_log_group.api_logs[0].name, "")
}

output "role_arn" {
  description = "ARN of the IAM role for API Gateway logging"
  value       = try(aws_iam_role.apigw_logging[0].arn, "")
}
