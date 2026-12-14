# Labs

# Lab: [Lab 3 - Variables]

## Objective

Take code from lab 1 and use a variable for the instance type instead

## Output

I copued the code over to this directory, created a new file called variables.tf and in that I defined a new variable called `instance_type` with type `string` and `default` value of `t3.micro`. This can then replace the hard coded value of t3.micro in ec2.tf by using `var.instance_type`.

I then built on top of this an used a `terraform.tfvars` file which is considered best practice.

## Challenges

No challenges.

## What I Learned

Key thing I learned here was the basics of using variables, how to define them and call them in my resource blocks.



