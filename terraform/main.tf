resource "aws_instance" "devops_server" {
  ami           = "ami-064bdbef84ba64db6"
  instance_type = "t3.small"

  tags = {
    Name = "Trend-DevOps-server"
  }
}
