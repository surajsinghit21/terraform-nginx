resource "aws_instance" "nginx_server" {
  ami                    = "ami-07a00cf47dbbc844c" # Amazon Linux 2 (Mumbai)
  instance_type          = var.instance_type
  #key_name               = var.key_name
  vpc_security_group_ids = [var.sg_id]
  subnet_id = var.subnetid
  user_data = file("${path.module}/userdata.sh")

  tags = {
    Name = "nginx-server"
  }
}
