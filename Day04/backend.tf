terraform {
  backend "s3" {
    bucket       = "aak47-terraform-remote-state"
    key          = "Day04/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true

    # Floci-specific overrides for S3 backend
    access_key                  = "test"
    secret_key                  = "test"
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
    use_path_style              = true

    endpoints = {
      s3 = "http://localhost:4566"
    }
  }
}