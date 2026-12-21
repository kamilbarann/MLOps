output "bucket_arns" {
  value = {
    "${var.regions[0]}" = aws_s3_bucket.s3_us_east_1.arn,
    "${var.regions[1]}" = aws_s3_bucket.s3_us_west_2.arn,
  }
}

output "bucket_regions" {
  value = {
    "${aws_s3_bucket.s3_us_east_1.id}" = var.regions[0],
    "${aws_s3_bucket.s3_us_west_2.id}" = var.regions[1],
  }
}

output "replication_status" {
  value = {
    "${aws_s3_bucket.s3_us_east_1.id}" = try(aws_s3_bucket_replication_configuration.s3_us_east_1[0].rule[0].status, "Disabled"),
    "${aws_s3_bucket.s3_us_west_2.id}" = var.enable_replication ? "Destination" : "Disabled",
  }
}
