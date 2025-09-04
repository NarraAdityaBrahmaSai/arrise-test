resource "aws_instance" "ec2_instances" {
  for_each = { for inst in var.ec2_instances : inst.name => inst }

  ami           = each.value.ami_id
  instance_type = each.value.instance_type
  key_name      = each.value.key_name

  associate_public_ip_address = lookup(each.value, "public_ip", true)

  root_block_device {
    volume_type = each.value.volume_type
    volume_size = each.value.volume_size

    iops = contains(["io1", "io2"], each.value.volume_type) ? lookup(each.value, "iops", 1000) : null
  }

  tags = {
    Name = each.value.name
  }
}
