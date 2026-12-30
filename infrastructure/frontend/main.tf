
# Frontend stack — S3 + CloudFront for the Vite/React SPA

locals {
  cloudfront_aliases = length(var.cloudfront_aliases) > 0 ? var.cloudfront_aliases : (
    var.dns_record_name != "" ? [var.dns_record_name] : []
  )
}

check "acm_certificate_with_custom_domain" {
  assert {
    condition     = length(local.cloudfront_aliases) == 0 || var.acm_certificate_arn != null
    error_message = "acm_certificate_arn must be set when custom domains are configured."
  }
}

module "cloudfront" {
  source = "../modules/cloudfront"

  application = var.application
  environment = var.environment

  bucket_name       = var.bucket_name
  force_destroy     = var.force_destroy
  enable_versioning = var.enable_versioning

  aliases             = local.cloudfront_aliases
  acm_certificate_arn = var.acm_certificate_arn
  enable_spa_routing  = var.enable_spa_routing

  tags = {
    Component = "cloudfront"
  }
}
