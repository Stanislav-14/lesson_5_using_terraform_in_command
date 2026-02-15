output "bucket_name_out" {
  value = yandex_storage_bucket.s3_bucket.bucket
}

output "access_key_for_bucket" {
  value = yandex_iam_service_account_static_access_key.static_key_bucket.access_key
  sensitive = true
}

output "secret_key_for_bucket" {
  value = yandex_iam_service_account_static_access_key.static_key_bucket.secret_key
  sensitive = true  
}

