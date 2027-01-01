locals {
  name = "blog-${var.environment}"

  tags = {
    project     = "blog"
    environment = var.environment
    owner       = "platform"
  }
}
