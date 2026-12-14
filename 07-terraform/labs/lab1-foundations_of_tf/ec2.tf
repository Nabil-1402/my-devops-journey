resource "aws_instance" "Test" {
  ami                     = "ami-00283b13c0c9ad59e"
  instance_type           = "t3.micro"
}
