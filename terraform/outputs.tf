output "public_ip" {
  value = aws_instance.vdi.public_ip
}

output "public_dns" {
  value = aws_instance.vdi.public_dns
}

output "dcv_url" {
  value = "https://${aws_instance.vdi.public_ip}:8443"
}

output "ssh_command" {
  value = "ssh -i <TU_KEY.pem> ubuntu@${aws_instance.vdi.public_ip}"
}
