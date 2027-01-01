variable "name" {
  description = "Goes in front of every name, for example blog-staging"
  type        = string
}

variable "recovery_days" {
  description = "Days a deleted file can still be recovered"
  type        = number
}

variable "purpose" {
  description = "What the files are; goes in the name of the bucket"
  type        = string
  default     = "uploads"
}

variable "keep_days" {
  description = "Days a file is kept before it is deleted. Null keeps it for good"
  type        = number
  default     = null
}

variable "read_from" {
  description = "Web pages that may read the files from the browser"
  type        = list(string)
  default     = []
}
