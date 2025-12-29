output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}

output "alb_dns_name" {
  description = "dns name of the application load balancer"
  value       = aws_lb.main.dns_name
}

output "ec2_instance_id" {
  description = "ID of the ec2 instance"
  value       = aws_instance.wordpress.id
}
