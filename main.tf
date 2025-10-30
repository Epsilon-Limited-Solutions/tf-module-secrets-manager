locals {
  common_tags = merge(
    var.tags,
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
      Module      = "tf-module-secrets-manager"
    }
  )
}

resource "aws_secretsmanager_secret" "this" {
  description             = var.description
  kms_key_id              = var.kms_key_id
  name                    = var.secret_name
  recovery_window_in_days = var.recovery_window_in_days

  tags = local.common_tags
}

resource "aws_secretsmanager_secret_version" "this" {
  count = var.secret_string != null ? 1 : 0

  secret_id     = aws_secretsmanager_secret.this.id
  secret_string = var.secret_string
}

resource "aws_secretsmanager_secret_rotation" "this" {
  count = var.rotation_enabled && var.rotation_lambda_arn != null ? 1 : 0

  secret_id           = aws_secretsmanager_secret.this.id
  rotation_lambda_arn = var.rotation_lambda_arn

  rotation_rules {
    automatically_after_days = var.rotation_days
  }
}
