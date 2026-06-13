resource "aws_security_group" "web" {
  name        = "${var.project_name}-${var.environment}-sg"
  description = "Allow HTTP and SSH"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP from internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-${var.environment}-sg"
  })
}

resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true
  key_name                    = var.key_name

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl enable httpd
              systemctl start httpd

              cat <<HTML > /var/www/html/index.html
              <html>
                <head>
                  <title>Terraform ${var.environment}</title>
                </head>
                <body>
                  <h1>Hello from Terraform</h1>
                  <p>Environment: ${var.environment}</p>
                  <p>This server was created using a Terraform module.</p>
                </body>
              </html>
              HTML
              EOF

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file(var.private_key_path)
    host        = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "echo 'Remote provisioner connected successfully'",
      "sudo mkdir -p /opt/terraform-demo",
      "echo '${var.environment}' | sudo tee /opt/terraform-demo/environment.txt"
    ]
  }

  provisioner "local-exec" {
    command = "echo EC2 instance ${self.id} created with public IP ${self.public_ip}"
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-${var.environment}-ec2"
  })
}
