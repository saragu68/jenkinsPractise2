output "public_ip" {
   value = aws_instance.createInstance_jk.public_ip
}

output "jenkins_url" {
  value = "http://${aws_instance.createInstance_jk.public_ip}:8080"
}