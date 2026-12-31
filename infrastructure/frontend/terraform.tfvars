# Copy to terraform.tfvars. Do not commit terraform.tfvars.

aws_region  = "us-east-1"
environment = "dev"
application = "cdec-alpha-cbzpb3738"

acm_certificate_arn = "arn:aws:acm:us-east-1:262370457621:certificate/0be43778-2bb4-42bb-bf7b-201c8bacbc19"

# Use a domain you own — example.com is reserved by AWS and will fail
dns_zone_name   = "starkindustries.click"
dns_record_name = "www.starkindustries.click"
