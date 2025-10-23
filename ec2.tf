# Get existing VPC by tag name
data "aws_vpc" "lab_vpc" {
  filter {
    name   = "tag:Name"
    values = ["cmtr-xv69vdlr-vpc"]
  }
}

# Get one subnet from that VPC
data "aws_subnets" "lab_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.lab_vpc.id]
  }
}

# Get existing security group by name and VPC
data "aws_security_group" "lab_sg" {
  filter {
    name   = "group-name"
    values = ["cmtr-xv69vdlr-sg"]
  }

  vpc_id = data.aws_vpc.lab_vpc.id
}

# Create EC2 instance in that VPC
resource "aws_instance" "cmtr_xv69vdlr_ec2" {
  ami           = "ami-0c7217cdde317cfec" # Amazon Linux 2 (us-east-1)
  instance_type = var.instance_type
  key_name      = aws_key_pair.cmtr_xv69vdlr_keypair.key_name

  subnet_id              = data.aws_subnets.lab_subnets.ids[0]
  vpc_security_group_ids = [data.aws_security_group.lab_sg.id]

  tags = {
    Name    = "cmtr-xv69vdlr-ec2"
    Project = "epam-tf-lab"
    ID      = "cmtr-xv69vdlr"
  }
}
