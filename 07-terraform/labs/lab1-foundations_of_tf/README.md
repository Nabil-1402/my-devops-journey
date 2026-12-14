# Labs


# Lab: [Lab 1 - Launch an EC2 instance]

## Objective

Launch an EC2 instance using terraform code.

## Commands Used

`terraform init`

`aws configure`

`terraform plan`

`terraform apply`

## Output
I first ran a `terraform init` and got this:
![pictuure of terraform init command] (screenshots/Screenshot 2026-12-14 at 13.55.16.png)

Then I ran `terraform plan` after writing the code to create an EC2 instance and this plan report was shown:
![Terraform plan summary] (screenshots/Screenshot%202026-12-14%20at%2014.43.24.png)

Finally I ran `terraform apply` to create the resources mentioned in the plan:
![Terraform apply result] (screenshots/Screenshot%202026-12-14%20at%2014.45.28.png)

An EC2 instance was created on my AWS console with all the matching details mentioned in the ec2.tf file.
![EC2 Instance in AWS console] (screenshots/Screenshot%202026-12-14%20at%2014.48.23.png)

## Challenges

First challenge I had was when I was running `terraform plan` I kept getting this error: 

Planning failed. Terraform encountered an error while generating this plan.

╷
│ Error: Retrieving AWS account details: validating provider credentials: retrieving caller identity from STS: operation error STS: GetCallerIdentity, https response error StatusCode: 403, RequestID: b13b7eda-4647-4fc8-b4f5-c949d75f40fe, api error InvalidClientTokenId: The security token included in the request is invalid.

I fixed this by running `aws configure` and then entering in my access key detail. I do know that this is not best practice and so the current key will be rotated after this lab is over.



## What I Learned

This lab taught me how to implement the foundations of terraform covering `init`, `plan` and `apply`. It taught me how to use the terraform registry documentation to create an EC2 instance on my AWS account.

