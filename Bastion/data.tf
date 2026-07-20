data "aws_ami" "amazon_latest" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "nikita-tfstate-2026"
    key    = "network/terraform.tfstate"
    region = "il-central-1"
  }
}