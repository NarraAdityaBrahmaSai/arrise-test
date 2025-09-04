variable "ec2_instances" {
  description = "List of EC2 instances with different configurations"
  type = list(object({
    name          = string
    instance_type = string
    volume_type   = string
    volume_size   = number
    key_name      = string
    ami_id        = string
    iops          = optional(number)
    public_ip     = optional(bool)
  }))
}
