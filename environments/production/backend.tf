terraform {
  backend "s3" {
    bucket       = "blog-infra-state-2748"
    key          = "production/terraform.tfstate"
    region       = "us-east-2"
    use_lockfile = true
  }
}
