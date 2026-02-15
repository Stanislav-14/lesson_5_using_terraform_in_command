resource "yandex_storage_bucket" "s3_bucket" {
  bucket     = var.bucket_name
  max_size   = var.bucket_size
  folder_id  = var.folder_id
  access_key = yandex_iam_service_account_static_access_key.static_key_bucket.access_key
  secret_key = yandex_iam_service_account_static_access_key.static_key_bucket.secret_key
  force_destroy = false
  versioning {
    enabled = true
  }

}

resource "yandex_storage_bucket_grant" "bucket_grant" {
  bucket = var.bucket_name
  grant {
    id          = var.grant_user_id
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }
}

resource "yandex_storage_bucket_iam_binding" "bucket_binding" {
  bucket = yandex_storage_bucket.s3_bucket.bucket
  role   = var.role_bucket

  members = [
    "serviceAccount:${var.grant_user_id}",
  ]
}

resource "yandex_iam_service_account_static_access_key" "static_key_bucket" {
  service_account_id = var.grant_user_id
  description        = "Static key for bucket"
}