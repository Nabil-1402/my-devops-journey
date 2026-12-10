# Lab: [VPC & Networking]

## Objective

Create a custom VPC with one public and one private subnet, set up the correct routing for internet access, and deploy EC2 instances across them.

Tasks

1. Create the VPC





Custom VPC (e.g. 10.0.0.0/16)



One public subnet



One private subnet

2. Internet Access





Create and attach an Internet Gateway



Create an Elastic IP



Create a NAT Gateway in the public subnet

3. Route Tables





Public route table → default route via IGW



Private route table → default route via NAT Gateway

4. EC2 Instances





Public EC2: launch in public subnet with public IP



Private EC2: launch in private subnet without public IP

5. Security





Public EC2 SG: allow SSH/HTTP only from your IP



Private EC2 SG: allow only internal access (e.g. from public EC2 or Bastion host)


## Output

I created a VPC with 2 subnets (one private and one public), attachig a NAT gateway and internet gateway creating two EC2 instances and editing their inbound rules for security
## Challenges

One issue I faced was adding the security rules on the inbound side. When I first made my instances I forgot to apply these rules so I had to figure out a way to edit the rules after creation. I searched online how to do that as there was no obvious way to do so at first. The fix was to go to instances -> click instance -> security tab -> click launch wizard SG group -> inbound tab -> edit rules.

When I tried changing the private instance to only allow traffic from the public instance I ran into the problem of trying to change the source type of an existing rule. I had to delete the rule and recreate it to allow the source to be from the public instance SG.

## What I Learned

This assignment taught me how to set up a VPC with subnets and other components to allow secure traffic to flow between each component.


