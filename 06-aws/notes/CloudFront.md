# Notes: CDN (CloudFront)

## Key Concepts

- **Amazon CloudFront** is AWS’s content delivery network (CDN). It caches content at edge locations closer to users.
- An **origin** is the source CloudFront retrieves content from when it is not already cached. Origins can include S3 buckets, ALBs, EC2 instances, and other HTTP backends.
- CloudFront can use an **S3 bucket as an origin**. Origin Access Control (OAC) can restrict access so that CloudFront is allowed to access the bucket.
- CloudFront can use an **ALB or EC2 instance as an origin**. The origin must be reachable by CloudFront, either through a public endpoint or as a private VPC origin.
- **Caching** lets CloudFront serve previously requested content from an edge location, reducing the number of requests that reach the origin.
- CloudFront integrates with AWS Shield and AWS WAF to help protect applications from DDoS attacks and other threats.

## What I Learned

- A user’s request first reaches a CloudFront edge location. If the requested content is cached there, CloudFront serves it from the edge. If not, CloudFront retrieves it from the origin and can cache it for later requests.
- Content is cached at edge locations when requested; it is not automatically copied to every edge location.
- CloudFront can use S3, ALB, or EC2 as an origin, but the setup and access controls depend on the origin type.
- For a public ALB or EC2 origin, CloudFront needs to reach a publicly reachable endpoint. The origin’s security group can be restricted to CloudFront’s managed origin-facing IP prefix list.
- A private ALB or EC2 instance can also be used through a CloudFront VPC origin, allowing CloudFront to reach it without exposing it to the public internet.
- OAC is used to control CloudFront access to an S3 bucket. It is separate from the network access controls used for ALB and EC2 origins.

## Your Notes

### CloudFront

Amazon CloudFront is AWS’s content delivery network (CDN). It is designed to improve performance by caching content closer to users at edge locations.

Instead of every request going all the way back to an origin server, such as an S3 bucket, EC2 instance, or ALB, CloudFront can serve cached content from an edge location closer to the user. This can result in faster load times, a better user experience, and fewer requests reaching the origin server.

CloudFront also helps with security. It integrates with AWS Shield and AWS WAF to help protect resources from DDoS attacks and other potential threats.

### CloudFront Origins

An origin is where CloudFront gets the content it delivers to users.

#### S3 bucket

- Used to distribute files and cache them at edge locations.
- Origin Access Control (OAC) can help secure access to the bucket.
- CloudFront can also be configured to forward upload requests to S3.

#### Custom HTTP origin

CloudFront can use an HTTP backend as an origin, including:

- An Application Load Balancer (ALB).
- An EC2 instance.
- An S3 website endpoint, after enabling the bucket as a static S3 website.
- Another HTTP backend.

### CloudFront at a High Level

A client, such as a web browser, requests an image from a site, such as `CoderCO.jpg`.

The request goes to a CloudFront edge location. If the requested image is already cached there, CloudFront serves it directly. If it is not cached, CloudFront requests it from the origin, which could be an S3 bucket or another HTTP server.

The origin sends the content back to CloudFront. CloudFront can cache it at that edge location, then return it to the client. Later requests for the same content may be served from the cache.

### CloudFront with S3 as an Origin

- An S3 bucket acts as the origin and stores files, images, or videos.
- When a user requests an object, CloudFront checks whether it is cached at the edge location handling the request.
- If the object is not cached there, CloudFront retrieves it from the S3 origin.
- With Origin Access Control and bucket policies, you can configure the bucket so that CloudFront can access the S3 files while direct access is restricted.

Objects are cached as users request them. They are not automatically copied to every edge location.

### CloudFront with an ALB or EC2 Instance as an Origin

CloudFront can send requests to an ALB or EC2 instance that serves an application. There are two common ways to make the origin reachable.

#### Public custom origin

The ALB or EC2 instance has a publicly reachable endpoint. You configure that endpoint as the CloudFront origin. CloudFront’s origin-facing servers connect to it when they need content that is not already cached.

For an AWS origin protected by a VPC security group, you can allow inbound traffic from the CloudFront managed prefix list, `com.amazonaws.global.cloudfront.origin-facing`. This allows CloudFront origin-facing servers to reach the origin. Remove other inbound rules if you want to prevent direct access from other sources.

#### Private VPC origin

CloudFront can also connect to an ALB or EC2 instance in a private subnet using a **VPC origin**. In this setup, the origin does not need to be publicly accessible. CloudFront connects to it through a private connection, and the origin’s security group must allow the required traffic from the CloudFront VPC origin.

This means an ALB or EC2 origin does not always need a public IP or public endpoint. The right setup depends on whether you configure it as a public custom origin or a private VPC origin.
