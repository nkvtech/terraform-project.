#----------------------------------------------------------
#   Final Project Terraform
#     this on Creating AS2
#   Made by Nikita
#----------------------------------------------------------


provider "aws" {
    region = var.region
}



#--------------------------------------SECURITY-GROUP--------------------------------

resource "aws_security_group" "bastion_sg" {
  name        = "bastion_sg"
  description = "Allow SSH and web inbound, all outbound"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id

  dynamic "ingress" {
    for_each = [ 22]
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

tags = merge(var.common_tags, {
  Name = "Bastion_security_group"
})
}

#--------------------------aws-autoscaling-group------------------------------------

resource "aws_autoscaling_group" "bastion" {
  name = "bastion"
  min_size = 1
  max_size = 2
  desired_capacity = 1
  vpc_zone_identifier = data.terraform_remote_state.network.outputs.public_subnet_ids

  launch_template {
    id = aws_launch_template.bastion.id
    version = "$Latest"
  }
  
  tag {
    key = "Name"
    value = "bastion-asg-instance"
    propagate_at_launch = true
  }


}

#--------------------------Launch Template----------------------------------------------------------------------------------------------------------------------
resource "aws_launch_template" "bastion" {
  name_prefix            = "bastion-"
  image_id               = data.aws_ami.amazon_latest.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.bastion_sg.id]
  user_data              = filebase64("${path.module}/user_data.sh")

  tags = merge(var.common_tags, { Name = "bastion-lt" })
}



#-------------AWS_INSTANCE_AMAZON-------------------------

#resource "aws_instance" "my_amazon" {
 # count = 2

  #ami                    = data.aws_ami.amazon_latest.id
  #instance_type          = "t2.micro"
  #vpc_security_group_ids = [aws_security_group.bastion_sg.id]
  #subnet_id = data.terraform_remote_state.network.outputs.public_subnet_ids[count.index]
  #user_data              = file("user_data.sh")

 # tags = merge(var.common_tags, {
 # Name = "Bastion_security_group"
#})
#}




