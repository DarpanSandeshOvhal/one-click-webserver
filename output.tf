output "region_name" {
  value = "${var.my_default_region}"
}


output "EC2_name" {
  value = "${var.machine_name}"
}

output "EC2-ip" {
  value = aws_instance.virtual_machine.public_ip
}

output "website_url" {
  value = "http://${aws_instance.virtual_machine.public_ip}"
}