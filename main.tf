# Molecule: API Gateway CloudWatch Logging (IAM Role + Policy + Account + Log Group)

module "iam_role" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-iam-role-aws.git?ref=c6bc7003dc846b588c7334180f80217a3bad08f1"

  context            = module.this.context
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = { Service = "apigateway.amazonaws.com" }
    }]
  })
}

module "policy_attachment" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-iam-role-policy-attachment-aws.git?ref=c6719afbd6067eee7db36aaa5acc581d108bf413"

  context    = module.this.context
  role_name  = module.iam_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonAPIGatewayPushToCloudWatchLogs"

  depends_on = [module.iam_role]
}

resource "aws_api_gateway_account" "this" {
  cloudwatch_role_arn = module.iam_role.arn

  depends_on = [module.policy_attachment]
}

module "log_group" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-cloudwatch-log-group-aws.git?ref=d05ce1626c5f7079ed66a5888fb58e2556d4e9aa"

  context        = module.this.context
  name           = "/aws/apigateway/${var.name_prefix}"
  retention_days = var.retention_days
}
