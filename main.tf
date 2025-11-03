data "template_file" "user_data" {
  template = file("${path.module}/user_data.sh")

  vars = {
    docker_user = var.docker_username
    docker_pass = var.docker_password
  }
}

resource "aws_instance" "dock_instance" {
  ami                         = "ami-0cfde0ea8edd312d4"
  key_name                    = aws_key_pair.my_key.key_name
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.web_sg.id]

  user_data = data.template_file.user_data.rendered

  tags = {
    Name = "terraform-instance"
  }
}