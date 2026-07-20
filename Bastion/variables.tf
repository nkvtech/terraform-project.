variable "region" {
  type    = string
  default = "il-central-1"
}


variable "common_tags" {
  description = "Common tags with data owner"
  type = map(string)

  default = {
    Owner       = "Nikita"
    Project     = "Terraform Final Project"
    Environment = "dev_bastion"
    ManagedBy   = "Terraform"
  }
}
  
