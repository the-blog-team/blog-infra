variable "name" {
  description = "Goes in front of every name, for example blog-staging"
  type        = string
}

variable "cidr" {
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
