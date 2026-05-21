
provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "ansible_sg" {
  name = "ansible-ssh-access"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # For production, restrict this to your IP
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web_server" {
  ami           = "ami-0a1b6a02658659c2a"
  instance_type = "c7i-flex.large"
  vpc_security_group_ids = [aws_security_group.ansible_sg.id]
  key_name      = "ansible1" # Must exist in AWS
  tags = { Name = "Ansible-Target" }
}

output "instance_public_ip" {
  value = aws_instance.web_server.public_ip
}
