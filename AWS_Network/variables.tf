variable "region" {
  type    = string
  default = "il-central-1"
}

variable "project_name" {
  type    = string
  default = "terraform-final"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.11.0/24", "10.0.12.0/24"]
}



variable "env" {
  default = "dev"
  
}

variable "public_routes_cidr" {
  default = "0.0.0.0/0"
}


variable "db_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.21.0/24", "10.0.22.0/24"]
}


variable "common_tags" {
  description = "Common tags with data owner"
  type = map(string)

  default = {
    Owner       = "Nikita"
    Project     = "Terraform Final Project"
    Environment = "dev_network"
    ManagedBy   = "Terraform"
  }
}
 