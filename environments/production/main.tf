module "network" {
  source = "../../modules/network"

  name    = local.name
  cidr    = var.network_cidr
  subnets = var.subnets
}

module "uploads" {
  source = "../../modules/uploads"

  name          = local.name
  recovery_days = var.uploads_recovery_days
}

module "newsletter" {
  source = "../../modules/uploads"

  name          = local.name
  purpose       = "newsletter"
  recovery_days = var.uploads_recovery_days
  keep_days     = 30
  read_from     = ["https://newsletter.example.com"]
}
