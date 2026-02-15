module "s3_bucket" {
  source              = "../modules/s3_backet"
  cloud_id            = var.cloud_id
  folder_id           = var.folder_id
  bucket_name         = var.bucket_name
  bucket_size         = var.bucket_size
  grant_user_id       = var.grant_user_id
  service_account_key = local.service_account_key
}