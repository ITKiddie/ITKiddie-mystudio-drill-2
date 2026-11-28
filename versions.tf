terraform {
  backend "s3" {
    bucket       = "drill-web-2-bucket"
    key          = "drill-web-2/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}
