# Molecule: API Gateway CloudWatch Logging (IAM Role + Policy + Account + Log Group)

resource "aws_iam_role" "apigw_logging" {
  count = module.this.enabled ? 1 : 0

  name = "${module.this.id}-apigw-logging"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "apigateway.amazonaws.com" }
    }]
  })

  tags = module.this.tags
}

resource "aws_iam_role_policy_attachment" "apigw_logging" {
  count = module.this.enabled ? 1 : 0

  role       = aws_iam_role.apigw_logging[0].name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonAPIGatewayPushToCloudWatchLogs"
}

resource "aws_api_gateway_account" "this" {
  count = module.this.enabled ? 1 : 0

  cloudwatch_role_arn = aws_iam_role.apigw_logging[0].arn

  depends_on = [aws_iam_role_policy_attachment.apigw_logging]
}

resource "aws_cloudwatch_log_group" "api_logs" {
  count = module.this.enabled ? 1 : 0

  name              = "/aws/apigateway/${var.name_prefix}"
  retention_in_days = var.retention_days

  tags = module.this.tags
}
