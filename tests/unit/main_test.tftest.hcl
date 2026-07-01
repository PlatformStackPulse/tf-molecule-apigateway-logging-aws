# Unit Tests — tf-molecule-apigateway-logging-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Assertions target plan-KNOWN values only (tf-label id, input pass-throughs,
# resource counts). Computed arn/id attributes are unknown under a mock
# provider and are intentionally NOT asserted on.
#
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose

mock_provider "aws" {}

variables {
  # tf-label (module.this) required context
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # Module's own required input
  name_prefix    = "eg-test-rest"
  retention_days = 14
}

# ---------------------------------------------------------------------------
# When enabled (default), the module creates all four resources and derives
# the log group name from the name_prefix input.
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = length(aws_cloudwatch_log_group.api_logs) == 1
    error_message = "Expected exactly one CloudWatch log group when enabled"
  }

  assert {
    condition     = length(aws_iam_role.apigw_logging) == 1
    error_message = "Expected exactly one IAM role when enabled"
  }

  assert {
    condition     = output.log_group_name == "/aws/apigateway/eg-test-rest"
    error_message = "Log group name must be derived from the name_prefix input"
  }

  assert {
    condition     = aws_cloudwatch_log_group.api_logs[0].retention_in_days == 14
    error_message = "Log group retention must match the retention_days input"
  }
}

# ---------------------------------------------------------------------------
# When enabled = false, the module creates no resources and outputs are empty.
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_cloudwatch_log_group.api_logs) == 0
    error_message = "Expected no CloudWatch log group when disabled"
  }

  assert {
    condition     = length(aws_iam_role.apigw_logging) == 0
    error_message = "Expected no IAM role when disabled"
  }

  assert {
    condition     = output.log_group_arn == ""
    error_message = "log_group_arn output must be empty when disabled"
  }

  assert {
    condition     = output.role_arn == ""
    error_message = "role_arn output must be empty when disabled"
  }
}
