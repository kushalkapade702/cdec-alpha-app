aws_region  = "us-east-1"
environment = "dev"
application = "cdec-alpha-cbzpb3738"

bucket_name = "cdec-alpha-cbzpb3738-frontend-kushal2154"

dns_zone_name  = "starkindustries.click"
route53_zone_id = "YOUR_STARKINDUSTRIES_HOSTED_ZONE_ID"

dns_record_name = "www.starkindustries.click"

cloudfront_aliases = [
  "starkindustries.click",
  "www.starkindustries.click"
]

acm_certificate_arn = "YOUR_VERIFIED_ACM_CERTIFICATE_ARN"
