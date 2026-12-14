#Input variable
variable "instance_type" {
    type = string
    #default = "t3.micro"
}

#Local variable
locals {
    instance_ami = "ami-00283b13c0c9ad59e"
}

#Output variable
output "instance_id" {
  description = "The ID of the EC2 instance"
  value = aws_instance.Test.id
}