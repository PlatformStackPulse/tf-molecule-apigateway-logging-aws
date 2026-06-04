variable "name_prefix" {
  description = "Prefix for the log group name (e.g., 'xpd-dev-rest')"
  type        = string
}

variable "retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 30
}
