# VPC and Networking Lab

## Objective

Build a custom AWS VPC with a public and a private subnet. Configure internet access for each subnet through the appropriate gateway, deploy an EC2 instance in each subnet, and use security groups to control traffic.

## Architecture

![Architecture Diagram](screenshots/AWS%20VPC%20public-private%20network%20architecture.png)

## AWS components

- 1 custom VPC
- 1 public subnet
- 1 private subnet
- 1 Internet Gateway
- 1 NAT Gateway and Elastic IP
- 1 public route table
- 1 private route table
- 1 public EC2 instance
- 1 private EC2 instance
- Security groups for both instances

## Build summary

1. Created a custom VPC using the `10.0.0.0/16` CIDR block.
2. Created one public subnet and one private subnet.
3. Attached an Internet Gateway to the VPC.
4. Created an Elastic IP and used it for a NAT Gateway in the public subnet.
5. Configured the public route table to send internet-bound traffic (`0.0.0.0/0`) through the Internet Gateway.
6. Configured the private route table to send internet-bound traffic (`0.0.0.0/0`) through the NAT Gateway.
7. Launched a public EC2 instance with a public IP address.
8. Launched a private EC2 instance without a public IP address.
9. Configured the security groups to restrict access to the instances.

## Screenshots



### VPC and subnets

![VPC showing the public and private subnets](screenshots/Screenshot%202026-12-10%20at%2012.39.55.png)

### Internet and NAT Gateways

![Internet Gateway and NAT Gateway configuration](screenshots/Screenshot%202026-12-10%20at%2012.39.04.png)
(screenshots/Screenshot 2026-12-10%20at%2012.39.25.png)

### Route tables

![Public and private route table configuration](screenshots/Screenshot%202026-12-10%20at%2012.38.12.png)
![Route table for public subnet](screenshots/Screenshot%202026-12-10%20at%2012.38.26.png)
![Route table for private subnet](screenshots/Screenshot%202026-12-10%20at%2012.38.34.png)

### EC2 instances

![Public and private EC2 instances](screenshots/Screenshot%202026-12-10%20at%2012.36.50.png)

### Security groups

![Inbound security-group rules for the EC2 instances](screenshots/Screenshot%202026-12-10%20at%2012.37.10.png)

## Challenges and troubleshooting

One challenge was adding inbound security-group rules after launching the EC2 instances. I had not applied the rules during launch, and I initially couldn’t find where to change them.

I learned that I could update them from the instance details: open the instance, select the **Security** tab, choose its security group, open **Inbound rules**, and edit the rules there.

I also wanted the private instance to accept traffic only from the public instance. I tried changing the source type of an existing rule, but that option wasn’t available. I deleted the rule and created a new one with the public instance’s security group as the source.

## What I learned

- How public and private subnets use different routes for internet access.
- How an Internet Gateway and NAT Gateway serve different purposes.
- How to update security-group rules after an EC2 instance has been launched.
- How to use a security-group reference to allow traffic from a specific instance group.
- How VPC networking components work together to control connectivity.

## Key security rules

| Resource | Inbound access |
|---|---|
| Public EC2 security group | SSH and HTTP from my IP address |
| Private EC2 security group | Internal traffic from the public EC2 security group |

## Important note

A NAT Gateway allows instances in a private subnet to initiate outbound internet connections. It does not allow unsolicited inbound internet connections to those instances.

## Resources created

- Custom VPC
- Public and private subnets
- Internet Gateway
- NAT Gateway with Elastic IP
- Public and private route tables
- Public and private EC2 instances
- Security groups for controlled access