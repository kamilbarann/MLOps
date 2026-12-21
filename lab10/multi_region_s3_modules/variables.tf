variable "regions" {
  description = "AWS regions for the buckets"
  type        = list(string)
  default     = ["us-east-1", "us-west-2"]
}

variable "bucket_name_prefix" {
  description = "Prefix of the bucket names"
  type        = string
  default     = "multi-region-bucket"
}
