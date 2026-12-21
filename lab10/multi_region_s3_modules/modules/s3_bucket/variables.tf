variable "bucket_name_prefix" {
  description = "Prefix of the bucket name"
  type        = string
}

variable "region" {
  description = "AWS region of the bucket, must match the provider passed to the module"
  type        = string
}

variable "random_suffix" {
  description = "Random suffix that makes the bucket name unique"
  type        = string
}

variable "lifecycle_days" {
  description = "Number of days after which objects are moved to another storage class"
  type        = number
  default     = 90
}

variable "lifecycle_storage_class" {
  description = "Storage class that objects are moved to after lifecycle_days"
  type        = string
  default     = "GLACIER"
}
