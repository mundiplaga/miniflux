locals {
  secrets = [
    "pg-url",
    "pg-password",
    "oauth-client-id",
    "oauth-client-secret"
  ]
}

resource "aws_secretsmanager_secret" "miniflux_secrets" {
  #checkov:skip=CKV2_AWS_57:Password rotation is day 2
  #checkov:skip=CKV_AWS_149:KMS ignored for cost savings purposes in demo repo
  for_each = toset(local.secrets)
  name     = each.value
}

data "aws_secretsmanager_secret_version" "miniflux_secrets" {
  for_each  = toset(local.secrets)
  secret_id = aws_secretsmanager_secret.miniflux_secrets[each.value].id
}

resource "aws_lightsail_container_service" "miniflux" {
  name        = "miniflux"
  power       = "nano"
  region      = var.aws_region
  scale       = 1
  is_disabled = false

}

resource "aws_lightsail_container_service_deployment_version" "miniflux" {
  container {
    container_name = "miniflux"
    image          = "docker.io/miniflux/miniflux:2.3.6"

    environment = {
      ADMIN_USERNAME       = "admin"
      CREATE_ADMIN         = "1"
      LOG_FORMAT           = "json"
      LOG_LEVEL            = "warning"
      RUN_MIGRATIONS       = "1"
      ADMIN_PASSWORD       = data.aws_secretsmanager_secret_version.miniflux_secrets["pg-password"].secret_string
      DATABASE_URL         = data.aws_secretsmanager_secret_version.miniflux_secrets["pg-url"].secret_string
      OAUTH2_PROVIDER      = "google"
      OAUTH2_REDIRECT_URL  = "https://miniflux.9eepyyds4efca.us-east-2.cs.amazonlightsail.com/oauth2/google/callback"
      OAUTH2_USER_CREATION = "1"
      OAUTH2_CLIENT_SECRET = data.aws_secretsmanager_secret_version.miniflux_secrets["oauth-client-secret"].secret_string
      OAUTH2_CLIENT_ID     = data.aws_secretsmanager_secret_version.miniflux_secrets["oauth-client-id"].secret_string
    }

    ports = {
      8080 = "HTTP"
    }
  }

  public_endpoint {
    container_name = "miniflux"
    container_port = 8080

    health_check {
      healthy_threshold   = 2
      unhealthy_threshold = 2
      timeout_seconds     = 2
      interval_seconds    = 5
      path                = "/"
      success_codes       = "200-499"
    }
  }

  service_name = aws_lightsail_container_service.miniflux.name
}
