output "public_ip" {
  value = module.ec2_server.public_ip
}

output "instance_id" {
  value = module.ec2_server.instance_id
}
