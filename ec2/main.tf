data "aws_instance" "ubuntu_base" {
  filter {
    name   = "tag:Name"
    values = ["ec2-ubuntu"]
  }
  }



module "ec2_instances" {
  source = "../modules/ec2"

  ec2_instances = [
    {
      name          = "app-server-1"
      instance_type = "t2.micro"
      volume_type   = "gp2"
      volume_size   = 8
      key_name      = "key1"
      ami_id        = data.aws_instance.ubuntu_base.ami
    },
    {
      name          = "app-server-2"
      instance_type = "m5.large"
      volume_type   = "gp3"
      volume_size   = 20
      key_name      = "key2"
      ami_id        = data.aws_instance.ubuntu_base.ami
    },
    {
      name          = "db-server-1"
      instance_type = "t3.medium"
      volume_type   = "io1"
      volume_size   = 100
      key_name      = "key3"
      ami_id        = data.aws_instance.ubuntu_base.ami
      iops         = 3000
      public_ip = false
    },
    {
      name          = "cache-server-1"
      instance_type = "t3.small"
      volume_type   = "gp2"
      volume_size   = 10
      key_name      = "key4"
      ami_id        = data.aws_instance.ubuntu_base.ami
    },
    {
      name          = "worker-server-1"
      instance_type = "c5.large"
      volume_type   = "gp3"
      volume_size   = 50
      key_name      = "key5"
      ami_id        = data.aws_instance.ubuntu_base.ami
    }
  ]
}
