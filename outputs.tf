# ------------------------------------------------------------
# OUTPUTS
# ------------------------------------------------------------

# Public IP address of the EC2 instance
output "instance_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.cmtr_xv69vdlr_ec2.public_ip
}

# EC2 Instance ID (used for verification and tracking)
output "instance_id" {
  description = "EC2 instance ID for verification."
  value       = aws_instance.cmtr_xv69vdlr_ec2.id
}

# SSH key pair name used by the instance
output "keypair_name" {
  description = "Name of the SSH key pair created for EC2 access."
  value       = aws_key_pair.cmtr_xv69vdlr_keypair.key_name
}

# Security group attached to the instance
output "security_groups" {
  description = "List of security groups associated with the EC2 instance."
  value       = aws_instance.cmtr_xv69vdlr_ec2.vpc_security_group_ids
}





#output "instance_public_ip" {
#  description = "Public IP address of the EC2 instance."
#  value       = aws_instance.cmtr_xv69vdlr_ec2.public_ip
#}

#output "keypair_name" {
#  description = "Name of the SSH key pair created."
#  value       = aws_key_pair.cmtr_xv69vdlr_keypair.key_name
