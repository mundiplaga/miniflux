locals {
  secrets = [
    "pg-url",
    "pg-password"
  ]
}

resource "aws_secretsmanager_secret" "miniflux_secrets" {
  #checkov:skip=CKV2_AWS_57:Password rotation is day 2
  #checkov:skip=CKV_AWS_149:KMS ignored for cost savings purposes in demo repo
  for_each = toset(local.secrets)
  name     = each.value
}

# resource "aws_lightsail_container_service" "miniflux" {
#   name              = "miniflux"
#   power             = "nano"
#   region            = var.aws_region
#   scale             = 1
#   is_disabled       = false

# }

# resource "aws_lightsail_container_service_deployment_version" "miniflux" {
#   container {
#     container_name = "miniflux"
#     image          = "docker.io/miniflux/miniflux:2.3.6"

#     environment = {
#       ADMIN_USERNAME = "admin"
#       CREATE_ADMIN = "1"
#       LOG_FORMAT = "json"
#       LOG_LEVEL = "warning"
#       RUN_MIGRATIONS = "1"
#     }

#     ports = {
#       8080 = "HTTP"
#     }
#   }

#   public_endpoint {
#     container_name = "miniflux"
#     container_port = 8080

#     health_check {
#       healthy_threshold   = 2
#       unhealthy_threshold = 2
#       timeout_seconds     = 2
#       interval_seconds    = 5
#       path                = "/"
#       success_codes       = "200-499"
#     }
#   }

#   service_name = aws_lightsail_container_service.miniflux.name
# }
