provider "aws" {
  region = "us-west-2"
}

# EC2 Instance creation using your provided details
resource "aws_instance" "my_instance" {
  ami                   = "ami-03aa99ddf5498ceb9"
  instance_type         = "t2.nano"
  key_name              = "PW-2025-Oregon"  
  subnet_id             = "subnet-0420fcfe75888501d"
  security_groups       = ["sg-0c0889203acb92458"]

  associate_public_ip_address = false

  tags = {
    Name = "V2-PROD-Server"
  }
}
