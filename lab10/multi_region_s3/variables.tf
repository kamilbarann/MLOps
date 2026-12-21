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

variable "enable_replication" {
  description = "Whether to replicate objects from the first bucket to the second one"
  type        = bool
  default     = true
}

variable "replication_role_name" {
  description = "IAM role used by S3 for replication (LabRole in AWS Academy)"
  type        = string
  default     = "LabRole"
}
