resource "aws_instance" "server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.webSg.id]
  subnet_id              = aws_subnet.sub1.id

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("/Users/vijaya/Downloads/RSA.pem")
    host        = self.public_ip
    timeout     = "3m"
  }

  provisioner "file" {
    source      = "/Users/vijaya/Desktop/vij-aws-tf/Flask Application/app.py"
    destination = "/home/ec2-user/app.py"
  }

  provisioner "remote-exec" {
  inline = [
    "sudo yum update -y || sudo dnf update -y",
    "sudo yum install -y python3 python3-pip || sudo dnf install -y python3 python3-pip",
    "sudo pip3 install flask",
    "cd /home/ec2-user",
    "sudo nohup python3 app.py > app.log 2>&1 &"
  ]
}

}