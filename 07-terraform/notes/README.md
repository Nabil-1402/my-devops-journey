# Notes

# Terraform 

## Key Concepts

- Point 1
- Point 2

## Commands

`terraform init` - initialise your terraform project
`terraform plan` - This command is about previewing the changes terrform will make before they happen so you can make sure everything is just right.
`terraform apply` - Actually applying the proposed chnages stated in the plan
`terraform destory` - This is the command that safely and effciently tears down your infrastructure

## Examples

```hcl
Terraform{
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "5.62.0"
        }
    }
}

provider "aws" {
    #Configuration options
}
```

## What I Learned



## Your Notes

### IaC
Terraform is infrastructure as code (IaC). It is a tool that you could utilise in order to deploy those resources that you did manually in the cloud in the form of code. The benefit of this is that it is easy to adjust, easy to replicate and it is easy to scale. 

Terraform is a cloud agnostic tool. This means that it can deploy to any cloud and also different providers. It can also deploy K8s resources and certain things to vault. Terraform can be used as a tool in order to deploy to many different providers. This is done through the Terrafrom registry where it will instal certain plugins and API tools.

IaC can be stored in version controlled systems such as Git. Allowing you to track your changes, roll back to certain versions and also collaborate amonst team members. In a production environment that would often look like members in your team deploying to the same infrastructure, each pushing different bits of code and that is often managed by the `Terraform State file` and the `Terraform Lock file`.

### Infra Orchestration vs Config Management
Config management tools:
- Chef
- Ansible
- Puppet

Infra Orchestration tools:
- AWS CloudFormation
- Terraform

Terraform is an orchestration tool that will be used in order to deploy your servers such as Ec2 instances. A config management tool would integrate into that by using something like Ansible, for example, in which you will ve configuring your EC2 instances and these servers in order to run certain things such as hosting a WordPress server. 

### What is Terraform
You use terraform `plan` which will be comparing your current infrastrcuture as code, attempting to get that desired state in comparison to your current state and that mixes into the concept of state files. Once your plan is running according to plan you should then be running `apply`. This is where you are literally applying what your infrastructure as code is planning to do. 

### Tips for using Terraform
- Get hands on with the terraform documentation and registry
- Testing and Validation - when you are confuguring your IaC, it is important to know the implications of your code in a production environment. Comes through thoroughly checking your terraform plan and thoroughly making sure that it aligns with what you are trying to deploy. 
- Start with a small MVP (minimum viable product) then iterate - configuring the resources that you need in order to deploy it into the cloud an dthen you could iterate. By iterating we could focus on implementing maybe variables, maybe turning your code into a Terraform `module`. 
- Implement `Dry Software` engineering principle - "Do Not Repeat Yourself".

### Terraform State File
Your Terraform state file is the blueprint. It is actually a record of your existing infrastructure. It's a up-to-date record of your actual state. This is really importnat and helps ensure idempotency. This means that your terraform configuration, no matter how many times your run it, will produce the same result. It wouldn't deploy things multiple times and the result will be the same. And if you make a change to your configuration it wouldn't cause a complete change. It will just apply that particular change and if you make a change just to your terraform configuration, only that change will apply. 

#### Desired vs Current State
Your current state is the up-to-date record of your infrastructure. (.tfstate)

Your desired state is your terraform configuration (.tf). 

Your terraform state file compares your desired state to your actual infrastructure and that is how terraform is able to decide on what to do. 

### Terraform Providers
A plugin that allows you to interact with cloud platforms, services, or other technologies. It is what enables terraform to manage your resources in the cloud.

This is a provider block:
```hcl
Terraform{
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "5.62.0"
        }
    }
}

Provider "aws" {
    #Configuration options
}
```

Within the block, you have `required_providers`, which tells you which provider is being used and what your terraform code deponds on. The `source` tells you the source of the provider and is oftern formatted in namespace and then provider. 

The `provider block` has the `Provider` key word. It indicated what you are trying to configure via Terraform and then it is followed by the provider name. 

Once you obtain this code, the terraform block that is desired, then run terraform init. 

### Terraform init
Represents `initialise`. It sets the foundation for everything you do in terraform. It is the first command you run in any new or existing terraform project. 

The backend is where terraform stores the state of your infrastructure. This can be stored in a local file on your machine or remotely in a storage space like S3. It is also used to download your provider. 

### Terraform plan
This command is about previewing the changes terrform will make before they happen so you can make sure everything is just right. It allows you to see what your changes will do. Terraform analyses your config files, compares them to the current state of your infrastructure, and then generates a plan. 

The output of running the command represents our desired state. 

Resources are indicated with the following symbols:
- `+ create`: Resources that will be created
- `~ update in-place`: Resources that will be modified
- `- destroy`: Resources that will be deleted

Always look at the bottom for the plan summary. If you know that you're just trying to create resources them you should know that destroy should always be 0.

### Terraform apply
This is the command that actually makes things happen. It takes the execution plan, which we showed previously is generated by a Terraform plan and applies it to your infrastructure. This means that any resources terraform plans to create, update or destory will actually be implemented when you run the apply command.

#### What happens when you run terraform apply
Initially it will generate an execution plan. Then once you are able to confirm whether you want to apply these changes, it will perform the following actions which is your plan summary. After these changes are made, terraform will update the state file to reflect the current state of your infrastructure again, inorder to maintain idempotency. This is important because the state file is what terraform tracks. 

### Terraform destroy
This is the command that safely and effciently tears down your infrastructure. It is a convinient way to destoru all remote objects managed by a particular terraform configuration. 

#### What happens when you run terraform destory
It reads your configuration and state file. Terraform first reads your current configuration and state file to understand what resource it is managing. Then similar to plan, it generates a destruction plan but this details what resources to be destoryed. Terraform will prompt you to confirm before proceeding with the destruction. Once you confirm, terraform sends the necessary commands to the cloud provider in order to destory your resources. Then it updates the state file. 