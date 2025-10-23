resource "aws_key_pair" "cmtr_xv69vdlr_keypair" {
  key_name   = "cmtr-xv69vdlr-keypair"
  public_key = var.ssh_key

  tags = {
    Project = "epam-tf-lab"
    ID      = "cmtr-xv69vdlr"
  }
}
