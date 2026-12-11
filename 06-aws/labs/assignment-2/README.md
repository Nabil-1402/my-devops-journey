# Application Load Balancer Lab

A hands-on AWS networking lab deploying two EC2 web servers behind an Application Load Balancer (ALB). The ALB accepts incoming HTTP traffic and forwards requests to healthy instances in separate Availability Zones. The EC2 security group allows web traffic only from the ALB security group.

## Project goals

- Run two EC2 instances in one VPC, across separate Availability Zones.
- Use EC2 user data to install and start a web server on each instance.
- Return different page content from each server so traffic distribution is easy to observe.
- Route HTTP traffic through an ALB and target group.
- Restrict inbound HTTP on the instances to traffic from the ALB.
- Configure target health checks on `/` and confirm both targets become healthy.

## Architecture

![Architecture diagram](screenshots/Multi-AZ%20AWS%20Application%20Load%20Balancer%20Lab.png)

## Build summary

1. Created a VPC with subnets in `eu-west-2a` and `eu-west-2b`, plus an Internet Gateway and route table.
2. Launched two EC2 instances, one in each Availability Zone.
3. Added user-data scripts intended to install and start a web server and serve different content from each instance.
4. Created an ALB across the two public subnets, with an HTTP listener on port 80.
5. Created a target group, registered both instances, and set the health check path to `/`.
6. Configured the ALB security group to accept HTTP traffic and the EC2 security group to accept HTTP only from the ALB security group.
7. Opened the ALB DNS name and refreshed to observe pages identifying `eu-west-2a` and `eu-west-2b`.

## Results and screenshots


### 1. Initial test: Bad Gateway

This shows the initial failure while the web servers or target health checks were not yet working.

![Bad Gateway shown during the initial test](screenshots/Screenshot%202026-12-10%20at%2017.20.48.png)

### 2. Target group: both instances unhealthy

This captures the first target group state, when neither instance was passing its health check.

![Both EC2 targets unhealthy](screenshots/Screenshot%202026-12-10%20at%2017.22.45.png)

### 3. Target group: both instances healthy

This shows the final target group state after correcting the security-group mismatch.

![Both EC2 targets healthy](screenshots/Screenshot%202026-12-11%20at%2011.50.11.png)

### 4. Web server responding through the ALB

This shows a working page returned through the ALB DNS name. The two instances serve different content, so refreshing can show which instance handled a request.

![Web server working through the ALB](screenshots/Screenshot%202026-12-11%20at%2011.49.59.png)

## Challenge and troubleshooting

At first, the target group health checks showed the instances as unhealthy, and visiting the load balancer returned a Bad Gateway page. I checked the connections and security-group rules, then used Instance Connect to install the web server and its page manually. That made the targets healthy, but it did not explain why the original user-data setup had failed.

I recreated the resources and tried again with a fresh user-data script. The targets were still unhealthy, so I checked the security groups again. I had replaced the ALB security group with a new one, but the EC2 security group still allowed HTTP from the old ALB security group. The ALB therefore could not reach the instances for HTTP health checks. Once I updated the EC2 rule to reference the current ALB security group, the targets became healthy and the ALB served both pages.

### Troubleshooting lesson

When a target group reports a timeout, compare the instance security-group rule with the security group currently attached to the ALB. Referencing an old or different ALB security group can block both health checks and forwarded requests even when the rest of the setup looks correct.

## What I learned

- How an ALB listener, target group, EC2 instances, and health checks fit together.
- How an ALB can route requests to instances in different Availability Zones.
- How to use separate page content to confirm which target served a request.
- How security-group references control traffic between AWS resources.
- Why it is useful to give security groups clear names and verify the exact group attached to each resource when troubleshooting.

## Resources created

- 1 VPC
- 2 subnets in separate Availability Zones
- 1 Internet Gateway and route table
- 2 EC2 instances running web servers
- 1 Application Load Balancer
- 1 target group with an HTTP health check on `/`
- Security groups for the ALB and EC2 instances