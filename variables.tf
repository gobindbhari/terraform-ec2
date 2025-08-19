variable "ec2_ami" {
  default = "ami-0f918f7e67a3323f0"
  type    = string
}

variable "ec2_root_storage" {
  default = 15
  type    = number
}

variable "ec2_type" {
  default = "t2.micro"
  type    = string
}
