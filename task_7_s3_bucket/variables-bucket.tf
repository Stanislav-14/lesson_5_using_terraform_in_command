variable "cloud_id" {
  type    = string
  default = "b1gpt9ji7bna835e57op"
}
variable "folder_id" {
  type    = string
  default = "b1gcueo7ju4uif0skn7d"
}

variable "bucket_name" {
  type        = string
  default     = "terraform-netology-test-ksd"
  description = "Name of bucket"
}

variable "bucket_size" {
  type    = number
  default = 1073741824
}

variable "grant_user_id" {
  type    = string
  default = "aje2el4c4729s5jrmd63"
}