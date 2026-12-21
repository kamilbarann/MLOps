resource "random_id" "bucket_suffix" {
  count       = length(var.regions)
  byte_length = 4
}

resource "aws_s3_bucket" "s3_us_east_1" {
  bucket = "${var.bucket_name_prefix}-${var.regions[0]}-${random_id.bucket_suffix[0].hex}"
}

resource "aws_s3_bucket_versioning" "s3_us_east_1" {
  bucket = aws_s3_bucket.s3_us_east_1.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "s3_us_east_1" {
  bucket = aws_s3_bucket.s3_us_east_1.id

  rule {
    id     = "transition-to-glacier"
    status = "Enabled"

    filter {}

    transition {
      days          = 90
      storage_class = "GLACIER_IR"
    }
  }
}

resource "aws_s3_bucket" "s3_us_west_2" {
  bucket   = "${var.bucket_name_prefix}-${var.regions[1]}-${random_id.bucket_suffix[1].hex}"
  provider = aws.us_west_2
}

resource "aws_s3_bucket_versioning" "s3_us_west_2" {
  bucket   = aws_s3_bucket.s3_us_west_2.id
  provider = aws.us_west_2

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "s3_us_west_2" {
  bucket   = aws_s3_bucket.s3_us_west_2.id
  provider = aws.us_west_2

  rule {
    id     = "transition-to-glacier"
    status = "Enabled"

    filter {}

    transition {
      days          = 90
      storage_class = "GLACIER_IR"
    }
  }
}

data "aws_iam_role" "replication" {
  name = var.replication_role_name
}

resource "aws_s3_bucket_replication_configuration" "s3_us_east_1" {
  count = var.enable_replication ? 1 : 0

  role   = data.aws_iam_role.replication.arn
  bucket = aws_s3_bucket.s3_us_east_1.id

  rule {
    id     = "replicate-to-${var.regions[1]}"
    status = "Enabled"

    filter {}

    delete_marker_replication {
      status = "Disabled"
    }

    destination {
      bucket = aws_s3_bucket.s3_us_west_2.arn
    }
  }

  depends_on = [
    aws_s3_bucket_versioning.s3_us_east_1,
    aws_s3_bucket_versioning.s3_us_west_2,
  ]
}
