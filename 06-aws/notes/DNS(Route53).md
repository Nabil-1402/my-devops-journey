# Notes: DNS (Route 53)

## Key Concepts

- **DNS** translates human friendly domain names into IP addresses.
- **Amazon Route 53** is AWS’s managed DNS service. It can manage DNS records, domain names, and health checks.
- **Hosted zones** contain DNS records for a domain and its subdomains. Public hosted zones serve the public internet; private hosted zones are used within VPCs.
- **DNS records** include a name, type, value, routing policy, and usually a TTL.
- **Alias records** can point a domain or subdomain to supported AWS resources, including at the zone apex.
- **Routing policies** determine how Route 53 responds to DNS queries. Options include simple, weighted, failover, latency based, geolocation, geoproximity, IP based, and multi value.
- **Health checks** monitor endpoints or use other checks and CloudWatch metrics to assess resource health.

## What I Learned

- DNS follows a hierarchy: a resolver can ask root and top level domain servers before reaching the server responsible for a domain.
- Route 53 provides several ways to direct DNS queries, depending on whether the goal is to split traffic, choose a lower latency resource, respond to a failure, or direct users by location or IP.
- TTL controls how long DNS answers are cached. A higher TTL reduces queries but can leave clients with outdated records for longer; a lower TTL allows changes to take effect sooner but increases queries.
- CNAME records point a hostname to another hostname and cannot be used at the zone apex. Alias records can be used at the zone apex and can point to supported AWS resources.
- Route 53 health checks can work with routing policies to help return healthy resources.

## Your Notes

### Amazon Route 53

Amazon Route 53 is AWS’s managed DNS service. It is highly available, scalable, and fully managed. It acts as an authoritative DNS service, meaning that you can manage and update DNS records for your domains. It also lets you buy and manage domain names.

Route 53 has built in health check capabilities, meaning it can monitor the health of resources and respond accordingly. It is the only AWS service that offers a 100% SLA for availability. That means it is designed to never go down, which is crucial for DNS since it is the backbone of internet traffic routing.

It gets its name from port 53, the default port used for DNS queries.

### Hosted Zones

A hosted zone is like a container. It holds all the DNS records for a domain and its subdomains. It tells Route 53 how to route traffic.

Public hosted zones are used for routing traffic on the public internet. For example, if you have a domain like `application1.mypublicdomain.com`, you create a public hosted zone to define how traffic for that domain and its subdomains is handled.

Private hosted zones are used within VPCs. They are useful for managing internal traffic within one or more VPCs. For example, you might have a domain like `application1.company.internal` that only routes traffic within a private network. There is a small cost that you pay.

#### Public vs Private Hosted Zones

Public hosted zones are used when you want to manage DNS for a domain that will be accessible over the public internet. For example, if your client tries to access `example.com`, the public hosted zone resolves this to the correct public IP address. In short, public zones are internet facing.

Private hosted zones are used for internal networks. They are ideal when you need to handle DNS resolution within a VPC. For example, if you want `api.example.internal` or `db.example.internal` to route within your private infrastructure, you should create a private hosted zone. This way, your EC2 instances and database can communicate securely without exposing parts of your network to the outside world. In short, private zones are internal and VPC only.

### What Is DNS?

DNS stands for Domain Name System.

It takes human friendly names like `google.com` and translates them into machine friendly IP addresses. This translation allows your device to know where to connect and fetch the content you need.

DNS follows a hierarchical naming structure. It starts at the top level domain, `.com`, then moves to the domain name, `example.com`, and then to subdomain names like `www.example.com` or `api.example.com`. It is a layered system that helps everyone get to the right place on the internet.

#### DNS Terminology

- **Domain registrar:** The place where you go to buy a domain name, allowing you to register domain names.
- **DNS records:** Instructions for a domain, such as A, AAAA, CNAME, and NS records. These tell the internet where to send traffic.
- **Zone file:** Contains all the DNS records for a certain domain. It is a directory that keeps track of everything.
- **Name server:** Where your domain is hosted. It resolves DNS queries, deciding whether the answer is coming from an authoritative source. It is basically the decision maker for DNS requests.
- **Top level domain (TLD):** Things like `.com`, `.org`, and `.gov`. They sit at the top of the DNS hierarchy.
- **Second level domain (SLD):** The part of the domain that you register, like `amazon.com`, `google.com`, or `coderco.io`.

#### How DNS Works

1. You type `example.com` into your browser. This is asking where this place is located.
2. The request goes to a local DNS server. This server could be managed by a company or your ISP.
3. If the local DNS server does not know the answer, it asks higher authorities.
4. The first stop is the root DNS server, which is managed by ICANN. This server points to the TLD DNS server to ask next.
5. The TLD DNS server is asked and directs the request to the right SLD server. This server knows where `example.com` lives and returns the IP address.
6. The IP address is given to the local DNS server, which gives it to the client’s web browser.

### Route 53 Records

Think of Route 53 as a switchboard operator that directs traffic where it needs to go. Each domain or subdomain you own, like `example.com` or `api.example.com`, needs a record that tells Route 53 how to handle incoming requests.

A Route 53 record contains:

- The domain or subdomain name.
- The record type, such as A or AAAA. This defines what kind of record it is.
- The value, which is the actual target, such as an IP address.
- The routing policy, which defines how you want Route 53 to respond to queries.
- The TTL (Time To Live), which is how long the record is cached at DNS resolvers.

#### Route 53 Record Types

- **A:** Maps a hostname to IPv4.
- **AAAA:** Maps a hostname to IPv6.
- **CNAME:** Maps a hostname to another hostname.
  - The target is a domain name that must have an A or AAAA record.
  - You cannot create a CNAME record for the top node of a DNS namespace (the zone apex).
  - For example, you cannot create one for `example.com`, but you can create one for `www.example.com`.
- **NS:** Name servers for the hosted zone.
  - They control how traffic is routed for a domain.

#### Route 53 Records: TTL (Time To Live)

TTL is how long a DNS record is cached for.

A **high TTL**, for example 24 hours, means:

- Less traffic on Route 53.
- Records may be outdated for longer.

A **low TTL**, for example 60 seconds, means:

- More traffic on Route 53, making it more costly.
- Records are outdated for less time.
- Records are easier to change.

Except for Alias records, TTL is mandatory for each DNS record.

#### CNAME vs Alias

AWS resources such as Load Balancers and CloudFront expose an AWS hostname. Instead of sending users to a long, complicated AWS hostname, you may want to use a custom name that is easy to read and remember.

A CNAME record points a hostname to another hostname, for example, `app.mydomain.com` to `blabla.anything.com`. However, you can only use CNAME for non root domains.

Alias records in AWS are special. They point a hostname like `app.mydomain.com` to a root domain. Alias records are free of charge, and AWS provides built in health checks for them, making them a cost effective option.

The key takeaway is that if you are dealing with AWS resources and need more flexibility, use Alias records. CNAME records are more limited but still useful for specific non root domain needs.

#### Alias Records

Alias records are special DNS records that AWS provides to make it easier to work with resources in AWS, such as an ALB. Unlike a CNAME, which points to another hostname, an Alias record directly maps a hostname like `example.com` to an AWS resource. It automatically tracks changes to the IP address of your resource in AWS. So, even if AWS changes the IPs behind your ALB, you do not need to update them manually.

Unlike CNAME, an Alias record can be used for the top node of a DNS namespace (the zone apex), for example, `example.com`. Alias records for AWS resources are always A or AAAA types (IPv4 or IPv6). Unlike regular DNS records, you cannot set the TTL.

#### Alias Record Targets

Alias records are built to work with specific AWS resources.

Alias targets include:

- ELB
- CloudFront distributions
- API Gateway
- Elastic Beanstalk environments
- S3 websites
- VPC interface endpoints
- Global Accelerator
- Route 53 records in the same hosted zone

You cannot set an Alias record for an EC2 DNS name.

### Route 53 Routing Policies

In DNS terms, Route 53 does not route traffic itself. It helps your DNS server respond to queries with the correct answer.

Route 53 supports the following routing policies:

- **Simple:** Gives back the same IP address every time someone queries the domain.
- **Weighted:** Allows you to send a certain percentage of traffic to a server.
- **Failover:** If your main server goes down, this route can detect it and route traffic to a backup server.
- **Latency based:** Users are routed to servers that respond the fastest.
- **Geolocation:** Routes traffic based on where the user is located.
- **Multi value answer:** Provides multiple IP addresses in response to a DNS name. This can spread out the load without needing a full load balancer.
- **Geoproximity (using Route 53 Traffic Flow):** Like geolocation, but more customizable. It routes traffic based on the geographic location of resources and users, and can be adjusted using Route 53 Traffic Flow.

#### Simple Routing Policy

This is the most basic form of routing. You route traffic to a single resource. You can also return multiple values in the same record. If multiple values are returned, a random one is chosen by the client.

When Alias is enabled, specify only one AWS resource. Simple routing cannot be associated with health checks.

#### Weighted Routing Policy

Imagine you are splitting traffic between different servers but do not want a 50/50 split. With weighted routing, you control the percentage of requests that go to each resource by assigning weights to DNS records.

The formula is:

`Traffic (%) = Weight for a specific record / Sum of all the weights for all records`

The weights do not need to sum to 100. DNS records must have the same name and type. Weighted routing can be associated with health checks.

Use cases include load balancing between regions and testing new application versions.

Assign a weight of 0 to a record to stop sending traffic to a resource. If all records have a weight of 0, then all records will be returned equally.

#### Latency Based Routing Policy

When running an application with users around the world, users in different regions may experience different levels of latency. Latency based routing helps with this. Route 53 looks at where the user is located and picks the resource, such as an EC2 instance or ALB, with the lowest latency.

This is helpful when latency for users is a priority. Latency is based on traffic between users and AWS Regions. Germany users may be directed to the US if that has the lowest latency.

Latency based routing can be associated with health checks and has a failover capability.

#### Geolocation Routing Policy

Geolocation routing lets you direct traffic based on the user’s physical location. You can route traffic based on continents, countries, or even US states. If there is an overlap between locations, Route 53 sends the user to the most precise location.

It is a good idea to set up a default record as a fallback. If someone trying to access your website is from a location that does not have a rule, they will be redirected to the default.

Use cases include website localisation, restricting content distribution, and load balancing.

Geolocation routing can be associated with health checks.

#### Geoproximity Routing Policy

Geoproximity routing is like geolocation routing but with more control. While geolocation routes traffic purely based on the user’s location, geoproximity allows you to adjust how much traffic goes to a resource based on bias values.

You can expand or shrink the size of the region that gets traffic using a bias value. Bias values can range from 1 to 99 to increase traffic, or from -1 to -99 to decrease traffic.

This is useful when you have a resource in Europe and want to shift traffic to surrounding regions like Africa or the Middle East. You can expand the size of the region sending traffic to Europe by increasing the bias.

Resources can be:

- AWS resources, by specifying an AWS Region.
- Non AWS resources, by specifying latitude and longitude.

You must use Route 53 Traffic Flow to use this feature.

#### IP Based Routing Policy

IP based routing uses the user’s IP address to determine where to route traffic, instead of using geolocation or latency. You provide Route 53 with a list of CIDR blocks for your clients and map them to different locations or resources.

This is useful for optimising performance and reducing network costs by routing users from a certain ISP or region to a particular endpoint.

Example: route end users from a particular ISP to a specific endpoint.

#### Multi Value Routing Policy

When you have multiple resources and want Route 53 to return more than one resource in response to a query, this is the routing policy to use.

Route 53 can return multiple IP addresses or resources for a single DNS query. You can also use health checks so Route 53 only returns the addresses of healthy resources.

Route 53 returns up to 8 healthy records for each query, but multi value routing is not a replacement for an ALB.

### Route 53 Health Checks

Health checks help keep tabs on your resources to make sure they are up and running. If something goes wrong, Route 53 can help reroute traffic to another healthy instance.

- **Endpoint health checks:** Route 53 pings a server or application to see if it is alive. If it does not get a response, Route 53 knows something is wrong and can reroute traffic to a healthy instance.
- **Calculated health checks:** These rely on other health checks. For example, if you have multiple servers, a calculated health check determines the overall health of your system by combining the results of individual health checks. It is like a health status dashboard that gives you a bigger picture of your resource health.
- **CloudWatch based health checks:** Instead of checking whether a server is up or down, Route 53 can use metrics from CloudWatch to make decisions.

### Domain Registrar vs DNS Service

You buy or register your domain name with a domain registrar, typically by paying annual charges. The domain registrar usually provides a DNS service to manage your DNS records, but you can use another DNS service to manage them.

Example: purchase the domain from GoDaddy and use Route 53 to manage your DNS records.