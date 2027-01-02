environment  = "production"
region       = "us-east-2"
network_cidr = "10.1.0.0/16"

subnets = {
  public-a  = { cidr = "10.1.0.0/24", zone = "us-east-2a", public = true }
  public-b  = { cidr = "10.1.1.0/24", zone = "us-east-2b", public = true }
  public-c  = { cidr = "10.1.2.0/24", zone = "us-east-2c", public = true }
  private-a = { cidr = "10.1.16.0/20", zone = "us-east-2a", public = false }
  private-b = { cidr = "10.1.32.0/20", zone = "us-east-2b", public = false }
}

uploads_recovery_days = 365
