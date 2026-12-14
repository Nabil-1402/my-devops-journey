# Labs


# Lab: [Lab 2 - Configure Backend with Statefile]

## Objective

Configure a backend with a statefile inside an S3 bucket

## Commands Used

`terraform init`

## Output

I created an S3 bucket manually on my AWS console. Then I ran terraform init and this prepares the project, downloads the required provider, and connects Terraform to the S3 bucket for storing its state. It doesn’t create AWS resources. When I enter the bucket I made I can see the .tfstate file inside.

![inside remote backend](/screenshots/Screenshot%202026-12-14%20at%2015.33.30.png)

## Challenges

No challenges

## What I Learned

I learned about remote statefiles and how to configure your backend to create one. 

