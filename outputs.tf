output "instance_public_ip" {
  description = "Public IP address of the web server EC2 instance."
  value       = aws_instance.web.public_ip
}

output "instance_name" {
  description = "Name tag of the EC2 instance."
  value       = aws_instance.web.tags["Name"]
}

output "ami_id" {
  description = "AMI ID used to launch the EC2 instance (Ubuntu 24.04 LTS)."
  value       = data.aws_ami.ubuntu_24_04.id
}

output "ami_name" {
  description = "Human-readable AMI name used to launch the instance."
  value       = data.aws_ami.ubuntu_24_04.name
}

output "website_url" {
  description = "Full URL where the Apache web service is reachable."
  value       = "http://${aws_instance.web.public_ip}:${var.web_port}"
}

output "vpc_id" {
  description = "ID of the created Virtual Private Cloud."
  value       = aws_vpc.main.id
}

output "subnet_a_id" {
  description = "ID of the public subnet in eu-central-1a."
  value       = aws_subnet.public_a.id
}

output "subnet_b_id" {
  description = "ID of the public subnet in eu-central-1b."
  value       = aws_subnet.public_b.id
}

output "security_group_id" {
  description = "ID of the web security group."
  value       = aws_security_group.web.id
}
