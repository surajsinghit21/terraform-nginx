resource "aws_instance" "nginx_server" {
  ami                    = "ami-03bb6d83c60fc5f7c" # Amazon Linux 2 (Mumbai)
  instance_type          = var.instance_type
  #key_name               = var.key_name
  vpc_security_group_ids = [var.sg_id]

  user_data = file("userdata.sh")

  tags = {
    Name = "nginx-server"
  }
}
