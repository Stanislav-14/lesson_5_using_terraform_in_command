variable "cloud_id" {
  type = string
}
variable "folder_id" {
  type = string
}

variable "service_account_key" {
  type        = string
  description = "Key for account"
}

variable "bucket_name" {
  type        = string
  description = "Name of bucket"
}

variable "bucket_size" {
  type        = number
  description = "Size of bucket, if not stated will be dafault"
  default     = 1048576
}

variable "grant_user_id" {
  type        = string
  description = "ID of user for grants"
}

variable "role_bucket" {
  type        = string
  description = "Role of user in the bucket"
  default     = "storage.editor"
}