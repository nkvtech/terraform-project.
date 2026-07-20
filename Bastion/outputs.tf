output "asg_name" {
  value = aws_autoscaling_group.bastion.name
}

output "launch_template_id" {
  value = aws_launch_template.bastion.id
}

output "bastion_sg_id" {
  value = aws_security_group.bastion_sg.id
}