terraform {
  backend "s3" {
    bucket       = "jhansi-tfstate-1798197538"
    region       = "eu-north-1"
    key          = "Deploy-Two-Tier-Architecture/terraform.tfstate"
    use_lockfile = true
    encrypt      = true
  }
}
