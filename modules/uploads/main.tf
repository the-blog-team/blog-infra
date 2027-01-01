resource "aws_s3_bucket" "uploads" {
  bucket = "${var.name}-${var.purpose}-2748"
}

resource "aws_s3_bucket_versioning" "uploads" {
  bucket = aws_s3_bucket.uploads.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "uploads" {
  bucket = aws_s3_bucket.uploads.id

  rule {
    id     = "expire-deleted-uploads"
    status = "Enabled"

    filter {}

    noncurrent_version_expiration {
      noncurrent_days = var.recovery_days
    }
  }

  dynamic "rule" {
    for_each = var.keep_days == null ? [] : [var.keep_days]

    content {
      id     = "expire-old-files"
      status = "Enabled"

      filter {}

      expiration {
        days = rule.value
      }
    }
  }
}

resource "aws_s3_bucket_cors_configuration" "uploads" {
  count = length(var.read_from) > 0 ? 1 : 0

  bucket = aws_s3_bucket.uploads.id

  cors_rule {
    allowed_methods = ["GET"]
    allowed_origins = var.read_from
  }
}
