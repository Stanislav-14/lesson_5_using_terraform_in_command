output "example_bucket_config" {
  value     = <<-EOF
  backend "s3" {
    access_key = access_key
    secret_key = secret_key
    profile = "default"
    bucket = name_of_bucket
    key     = "terraform.tfstate"
    region = "ru-central1"

    use_lockfile = true
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }
    skip_region_validation = true
    skip_credentials_validation = true
    skip_requesting_account_id = true
    skip_s3_checksum = true
  }
  EOF
}