output "pub_ip" {
  value = aws_instance.main.public_ip
}

output "priv_ip" {
  value = aws_instance.main.private_ip
}

output "instance_id" {
  value = aws_instance.main.id
}