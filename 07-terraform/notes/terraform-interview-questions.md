# Notes

# Terraform Interview Questions

## Your Notes

### What is Terraform and how does it work?
- Terraform is an open source infrastructure as code tool developed by HashiCorp. 
- Talk about difference between infrastructure orechestration and config management
- throw in terms such as cloud agnostic, mentioning how it allows you to define, provision, and manage infrastructure across various cloud providers
- Mention it is idempotent and the benefits around that

### What are the benefits of using Infrastructure as Code?
- IaC provides automation, consistency and repeatability in infrastructure management
- Throw in the words of consistency, repeatability and automation when you can
- it enables version control
- reduces manual intervention 
- allows for faster and safer deployments

### What is the difference between terraform apply and terraform plan?
- mention what the basics of plan and apply are
- mention how terraform plan makes a comparison between desired state and actual state and sees what changes need to be implemented.
- apply actually applies the changes to your infrastructure and it's what executes teh plan

### What is a terraform provider?
- A plugin in terraform that interacts with APIs of cloud platforms, SaaS providers and other services to manage resources for example AWS.

### Explain the role of state in terraform
- Terraform keeps track of your infrastructure via a state file
- This file records all the resources that terraform manages, allowing it to know what changes need to be applied when you run commands like apply or destory
- like a blueprint
- without your state file you wouldnt be able to do the actions you need to do

### What is the purpose of a backend in terraform?
- backend defines where and how the terraform state is stored
- can be stored in state files locally or remotely, and they enable collaborationa nd versioning of state
- good to mention the use case for remote vs local state files
- mention terraform locking when describing remote backends and collaboration with wider team

### What is teh difference terraform import and terraform init?
- import brings existing infrastructure that was not created by terraform under terraform's management
- mention a use case for when terraform import will be important (production environment)
- init intialises the working directory containing your terraform configuration routes, dowlonoads the required plugins, and also initialises any module that you have configured

### How do you manage sensitive data in terraform?
- storing sensitive data in environment variables
- sensitive dat alike API keys, passwords and credentials should always be handled very carefully and you dont want to be causing any risks
- You could also utilise your remote backend like using AWS secret managemer to store secrets and sensitive data

### Purpose of terraform refresh?
- updates the state file to match the current real world infrastructure
- It queries the actual infrastructure to ensure terraform state is in sync with the latest reality.
- important to keep your state file in line with actual infrastructure 
