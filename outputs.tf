output "instance_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.cmtr_xv69vdlr_ec2.public_ip
}

output "keypair_name" {
  description = "Name of the SSH key pair created."
  value       = aws_key_pair.cmtr_xv69vdlr_keypair.key_name
}
