
# ----------------- outputs for single ------------------
# output "ec2_public_ip" {
#   value = aws_instance.my_instance.public_ip
# }

# output "ec2_Public_dns" {
#   value = aws_instance.my_instance.public_dns
# }


# ----------------- outputs for only when we use count ------------------
# output "ec2_public_ip" {
#   value = aws_instance.my_instance[*].public_ip
# }

# output "ec2_Public_dns" {
#   value = aws_instance.my_instance[*].public_dns
# }


# ----------------- outputs for only when we use for_each -----------------
output "ec2_public_ip" {
  value = [
    for key in aws_instance.my_instance : key.public_ip
  ]
}
output "ec2_Public_dns" {
  value = [
    for key in aws_instance.my_instance : key.public_dns
  ]
}