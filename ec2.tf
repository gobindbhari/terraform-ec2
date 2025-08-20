# resource "aws_instance" "example" {
#   ami           = "ami-0c55b159cbfafe1f0" # Replace with a valid Amazon Machine Image ID in ap-south-1
#   instance_type = "t2.micro"              # ✅ Instance type is set here
# }



#  create key
resource "aws_key_pair" "my_key" {
  key_name   = "terra-key"
  public_key = file("terra-key.pub")
}



# vpc security group
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

resource "aws_security_group" "my_sg_group" {
  name        = "automate-sg"
  description = "this is temporay"
  vpc_id      = aws_default_vpc.default.id # interpolation

  #   inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "ssh open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "http open"
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "nextjs app"
  }

  # outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access open"
  }

  tags = {
    Name = "Default VPC"
  }
}


# ec2 instance
resource "aws_instance" "my_instance" {
  #   count           = 1 # meta argument
  for_each = tomap({
    firstInstance  = "t2.micro"
    secondInstance = "t2.micro"
  })

  depends_on = [aws_security_group.my_sg_group, aws_key_pair.my_key]

  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_sg_group.name]
  #   instance_type   = var.ec2_type
  instance_type = each.value
  ami           = var.ec2_ami #ubuntu
  user_data     = file("install_nginx.sh")

  root_block_device {
    volume_size = env == "prod" ? 20 : var.ec2_root_storage
    volume_type = "gp3"
  }

  tags = {
    Name = each.key
  }
}
