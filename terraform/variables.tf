```hcl
variable "ami_id" {
  description = "Ubuntu AMI ID for the DevOps EC2 instance"
  type        = string
  default     = "ami-064bdbef84ba64db6"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small"
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "Trend-DevOps-server"
}
```
