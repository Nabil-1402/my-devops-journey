# Notes

# AWS Networking

## Key Concepts

- **Addressing and segmentation** — CIDR defines IP ranges. A VPC contains subnets, and each subnet belongs to one Availability Zone (AZ).
- **Internet access and routing** — Route tables direct traffic to targets such as internet gateways, NAT gateways, and VPC peering connections.
- **Traffic filtering** — Security groups are stateful and apply to network interfaces. Network ACLs are stateless and apply at the subnet boundary.
- **Private connectivity** — VPC peering connects two VPCs directly. VPC endpoints give resources private access to supported services.
- **IPv4 and IPv6** — A public NAT gateway provides outbound IPv4 internet access for private resources. An egress-only internet gateway allows connections initiated from the VPC over IPv6.

## Key words

- **`CIDR`** — Defines a range of IP addresses.
- **`VPC`** — Virtual Private Cloud. An isolated network with its own IP address ranges.
- **`Subnet`** — A range of IP addresses within a VPC that belongs to one Availability Zone.
- **`Internet Gateway`** — Attaches to a VPC and enables internet connectivity for resources with the appropriate addressing and routes.
- **`Route Table`** — Defines where traffic should go based on its destination IP address.
- **`Bastion Host`** — An EC2 instance in a public subnet used to SSH into instances in private subnets.
- **`NAT Instance`** — A self-managed EC2 instance that provides outbound internet access to resources in private subnets. It requires source/destination checking to be disabled.
- **`NAT Gateway`** — A managed AWS service that can provide outbound internet access to resources in private subnets.
- **`NACL`** — A stateless set of inbound and outbound rules at the subnet level.
- **`Security Group`** — A stateful set of rules that controls traffic to and from associated network interfaces.
- **`VPC Peering`** — A direct, non-transitive connection between two VPCs with non-overlapping CIDR blocks.
- **`VPC Endpoint`** — Provides private access to supported services such as Amazon S3, DynamoDB, CloudFormation, and Systems Manager.
- **`AWS PrivateLink / VPC Endpoint Service`** — Lets consumers connect privately to a service in another VPC through an interface endpoint. A Network Load Balancer can front the service.
- **`Egress-only Internet Gateway`** — Allows outbound IPv6 connections and their responses while blocking connections initiated from the internet.
- **`Transit Gateway`** — A central routing hub that connects VPCs and on-premises networks.

## What I Learned

- I learned how to read a CIDR prefix and work out how many IPv4 addresses it represents. A smaller prefix length gives a larger range, and AWS reserves five addresses in a standard IPv4 subnet.
- I learned to check the subnet’s route table when troubleshooting connectivity. Attaching an internet gateway to a VPC is only one part of setting up internet access.
- I learned why return traffic can pass through a security group but still be blocked by a network ACL. I need to check the ACL rules in both directions, including any ephemeral ports used for the response.
- I learned when to use VPC peering and when to use an endpoint. Peering needs routes on both sides. Interface endpoints use network interfaces and security groups, while gateway endpoints for S3 and DynamoDB use route tables.
- I learned how a single zonal NAT gateway can become a shared dependency for private subnets in several Availability Zones.

## Your Notes

### Understanding CIDR - IPv4

CIDR stands for **Classless Inter-Domain Routing**. It defines ranges of IP addresses and is used throughout AWS networking, including in security group rules.

A CIDR block such as `10.0.0.0/24` has two parts.

- **Base address** — The first address in the block. In this example, it is `10.0.0.0`.
- **Prefix length** — The number after the slash. It tells you how many bits are fixed. A `/0` covers the entire IPv4 address space, while a `/32` specifies one IPv4 address. A smaller prefix length gives a larger range.

### Public vs Private IP (IPv4)

The private IPv4 ranges are:

| CIDR block | Address range |
| --- | --- |
| `10.0.0.0/8` | `10.0.0.0`–`10.255.255.255` |
| `172.16.0.0/12` | `172.16.0.0`–`172.31.255.255` |
| `192.168.0.0/16` | `192.168.0.0`–`192.168.255.255` |

The AWS default VPC uses `172.31.0.0/16`, which falls within `172.16.0.0/12`.

Private IPv4 addresses are intended for internal networks and cannot be routed over the public internet. Other IPv4 ranges are reserved for special purposes such as loopback and link-local traffic.

Public IPv4 addresses can be routed over the internet. Whether a resource is reachable also depends on routing and security rules.

### Default VPC Walkthrough

If you launch an EC2 instance without specifying a VPC or subnet, AWS can place it in a default subnet in the Region’s default VPC. The default VPC comes with an internet gateway and a route to it. Default subnets also assign public IPv4 addresses to instances by default.

### VPC - Subnet (IPv4)

Subnets divide a VPC’s address space. Each subnet belongs to one Availability Zone. Placing resources in subnets across multiple AZs can improve availability.

A **public subnet** has a direct route to an internet gateway. A **private subnet** has no direct route to an internet gateway.

AWS reserves the first four and last IPv4 addresses in a standard subnet. For `10.0.0.0/24`, those addresses are:

- `10.0.0.0` — Network address.
- `10.0.0.1` — Reserved for the VPC router.
- `10.0.0.2` — Reserved for DNS.
- `10.0.0.3` — Reserved for future use.
- `10.0.0.255` — Broadcast address. AWS reserves it even though VPCs do not support broadcast.

### Internet Gateway (IGW)

An internet gateway allows communication between resources in a VPC and the internet. It is horizontally scaled, redundant, and highly available.

For a custom VPC, create an internet gateway and attach it to the VPC. Then add the appropriate route to the subnet’s route table. For direct IPv4 internet access, the instance also needs a public IPv4 address or an Elastic IP address.

### Bastion Hosts

A bastion host is an EC2 instance in a public subnet that you can use to SSH into instances in private subnets.

Configure the bastion’s security group to allow inbound SSH from a trusted CIDR, such as your office’s public IP range. Configure the private instance’s security group to allow SSH from the bastion’s security group.

### NAT Gateway

NAT stands for **Network Address Translation**. A public NAT gateway lets instances in private subnets initiate internet connections and receive responses. It blocks unsolicited connections from the internet.

For a **zonal public NAT gateway**, place the gateway in a public subnet, associate an Elastic IP with it, and point the private subnet’s default IPv4 route at the gateway. The public subnet needs a route to the internet gateway. You do not attach a security group to the NAT gateway.

The traffic path is **private instance → NAT gateway → internet gateway**. AWS manages the gateway, and charges apply for the time it is provisioned and the data it processes.

#### Availability

A zonal NAT gateway is highly available within its own AZ. If private subnets in several AZs share one zonal gateway, they depend on that gateway for internet access. For a zonal setup, you can deploy a gateway in each AZ that needs outbound access and route each private subnet through the gateway in its own AZ.

### NAT Gateway vs. NAT Instance

| Feature | Zonal NAT Gateway | NAT Instance |
| --- | --- | --- |
| **Availability** | Highly available within one AZ. Additional gateways can cover other AZs. | You manage redundancy and failover. |
| **Bandwidth** | Scales automatically up to 100 Gbps. | Depends on the EC2 instance type. |
| **Maintenance** | Managed by AWS. | You manage OS patches, updates, and configuration. |
| **Cost** | Charged per hour and per amount of data processed. | Based on the EC2 instance and applicable network charges. |
| **Public IPv4** | Uses an Elastic IP for a zonal public gateway. | Uses a public IPv4 address or Elastic IP for internet access. |
| **Private IPv4** | Yes. | Yes. |
| **Security groups** | No. | Yes. |
| **Can act as a bastion host** | No. | Yes. |

### Networking Access Control List (NACL)

A network ACL filters inbound and outbound traffic at the subnet boundary. Each subnet is associated with one NACL, and one NACL can be associated with multiple subnets.

- NACLs are **stateless**, so you need rules for both the request and its response.
- Rules are evaluated from the lowest rule number to the highest. The first matching rule determines whether traffic is allowed or denied.
- The final `*` rule denies traffic when no numbered rule matches.
- Leaving gaps between rule numbers, such as `100`, `200`, and `300`, makes it easier to insert rules later.
- A newly created custom NACL denies traffic until you add allow rules.

### Security Groups & NACLs

Security groups control traffic at the network interface level. NACLs control traffic at the subnet boundary.

#### Incoming request

1. The inbound NACL rules must allow the request into the subnet.
2. The inbound security group rules must allow the request to reach the instance. The security group then automatically allows the response.
3. The outbound NACL rules must explicitly allow the response to leave the subnet. This can require allowing the client’s ephemeral port range.

#### Outgoing request

1. The outbound security group rules must allow the request from the instance.
2. The outbound NACL rules must allow the request to leave the subnet.
3. The inbound NACL rules must explicitly allow the response back into the subnet. The security group automatically allows the response to reach the instance.

### VPC Peering

VPC peering lets two VPCs communicate privately over the AWS network.

- The two VPCs must have non-overlapping CIDR blocks.
- Peering is non-transitive. If VPC A peers with VPC B and VPC B peers with VPC C, VPC A needs its own connection to communicate directly with VPC C.
- Update the relevant route tables on both sides so traffic can travel between the VPCs.

#### Good To Knows

You can establish a peering connection between VPCs in different AWS accounts or Regions. This lets separate teams or environments communicate privately.

You can reference security groups across a peering connection when both VPCs are in the same Region.

#### VPC Endpoints (AWS PrivateLink)

VPC endpoints let resources in a VPC access supported services privately over the AWS network. Interface endpoints use AWS PrivateLink. Gateway endpoints provide private access to S3 and DynamoDB through route tables.

With a VPC endpoint, resources can reach a supported service without an internet gateway or NAT gateway.

When troubleshooting, check DNS resolution and the endpoint security group for an interface endpoint. For a gateway endpoint, check the route tables associated with the endpoint.

#### Types of Endpoints

| Feature | Interface Endpoint | Gateway Endpoint |
| --- | --- | --- |
| **How traffic reaches the service** | Through endpoint network interfaces with private IP addresses. | Through a route table entry that targets the endpoint. |
| **Supported services** | Many AWS services and supported PrivateLink endpoint services. | Amazon S3 and DynamoDB. |
| **Security groups** | Associated with the endpoint network interfaces. | No security group on the endpoint. |
| **Endpoint charges** | Hourly and data processing charges apply. | No additional endpoint charge. |

### IPv6

IPv6 is the successor to IPv4 and provides about `3.4 × 10^38` unique addresses. AWS supports both public and private IPv6 address ranges.

An uncompressed IPv6 address has eight colon-separated hexadecimal groups, each ranging from `0000` to `ffff`.

#### IPv6 in VPC

AWS supports IPv4-only, dual-stack, and IPv6-only subnets. A dual-stack subnet supports both IPv4 and IPv6.

In a dual-stack subnet, an EC2 instance has a private IPv4 address and can also be assigned an IPv6 address. Internet connectivity depends on the addresses, routes, and security rules configured for each protocol.

#### IPv6 Troubleshooting

If an EC2 instance fails to launch in a dual-stack subnet, check whether the subnet has available IPv4 addresses. A subnet can run out of IPv4 addresses even when it has plenty of available IPv6 addresses.

If the subnet is out of IPv4 addresses, launch the instance in another subnet with capacity or create a new subnet if the VPC has enough address space.

### Egress-only Internet Gateway

An egress-only internet gateway lets resources initiate connections to the internet over IPv6 and receive responses. It blocks connections initiated from the internet.

To use it, add a route for `::/0` to the egress-only internet gateway in the subnet’s route table.