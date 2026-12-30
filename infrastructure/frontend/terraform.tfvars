
aws_region  = "us-east-1"
environment = "dev"
application = "cdec-alpha-cbzpb3738"

bucket_name = "cdec-alpha-cbzpb3738-frontend-kushal2154"

dns_zone_name   = "starkindustries.click"
route53_zone_id = "Z097337532L1OB5VK8JXP"

dns_record_name = "www.starkindustries.click"

cloudfront_aliases = [
  "starkindustries.click",
  "www.starkindustries.click"
]

acm_certificate_arn = "arn:aws:acm:us-east-1:262370457621:certificate/0be43778-2bb4-42bb-bf7b-201c8bacbc19"
