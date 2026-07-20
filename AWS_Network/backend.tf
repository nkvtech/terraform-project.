terraform {
  backend "s3" {
    bucket = "nikita-tfstate-2026"
    key    = "network/terraform.tfstate"
    region = "il-central-1"
    
  }
}