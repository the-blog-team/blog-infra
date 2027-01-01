variable "environment" {
  description = "Which copy of the blog this is"
  type        = string

  validation {
    condition     = contains(["staging", "production"], var.environment)
    error_message = "The environment must be staging or production."
  }
}

variable "region" {
  description = "AWS region where everything is made"
  type        = string
}

variable "network_cidr" {
  description = "Address range of the whole network"
  type        = string
}

variable "subnets" {
  description = "The subnets, by name. A public one has a way to the internet"
  type = map(object({
    cidr   = string
    zone   = string
    public = bool
  }))
}

variable "uploads_recovery_days" {
  description = "Days a deleted upload can still be recovered"
  type        = number

  validation {
    condition     = var.uploads_recovery_days >= 1
    error_message = "Deleted uploads must be kept for at least 1 day."
  }
}
