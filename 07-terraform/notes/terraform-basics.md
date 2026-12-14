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
`terraform import` - a powerful command which allows you to take existing resources into your cloud environment, resources that were either created manually and bring them under your terraform management
`terraform validate` - Validates the terraform configuration files in that responsive directory to ensure that they are syntactically valid and internally consistent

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

```hcl
Resource "aws_instance" "Test" {
    ami = "ami-01572eda7c4411960"
    instance_type = "t2.micro"
Tags = {
    Name = "Helloworld"
}
}
```

```hcl
Import {
    to = aws_instance.web
    id = "i-12345678"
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

### Resource Block
In terraform a resource block is used to define a piece of infrastructure that you want to manage, wether it is a virtual machine, database or networking components. The resource block is where you specify what you want to create, update or delete about that resource. 

```hcl
Resource "aws_instance" "Test" {
    ami = "ami-01572eda7c4411960"
    instance_type = "t2.micro"
Tags = {
    Name = "Helloworld"
}
}
```

Each resource block corresponds to a specific resource type provided by the terraform provider you are using. The first line in the code above defines the resource type and the name within your configuration. `aws_instance` is your instance type and then `Test` is the name of your resource. The attributes inside your resource block are `ami` (specifies the Amazon machine image), `instance_type` (here is configured with t2.micro, this attribute specifies the instance type), `Tags` is another attribute and its a way to label and categorise your resources. 

### Terraform Importing

`terraform import` - a powerful command which allows you to take existing resources into your cloud environment, resources that were either created manually and bring them under your terraform management.
First you need to identify the existing resource you want to manage with terraform. Then you have to create a resource block in terraform configuration. 

#### Importing Code Block
Use an import block to import instances using the id

```hcl
Import {
    to = aws_instance.web
    id = "i-12345678"
}
```

The main information that you want to extract is the instance ID. After you run an import always run a plan to ensure that the resources you imported and the resource block that you have configured for it matches your current infrastructure. 

### Local Statefiles
By default terraform stores your state file locally onto your machine right in your project directory. This is straightforward and works for simple setups. 

characteristics:
- Easy to set up
- No additional configuration required to store your state file locally
- Ideal for single user projects 

### Remote Statefile
These help solve many of the challenegs associated with teh local state file by storing that state in a central secure location that allows a collaborative approach. 

why they are better for more complex scenarios:
- multiple team members can access and update the same infrastructure state without risking conflicts or inconsistencies. 
- You also have to consider automatic locking, many remote backends like AWS S3, Terraform Cloud offer state locking. this helps prevent users from making changes at the same time, which reduces that risk of state corruption. 
- Automatic backups and security: remote backends can automatically back up your statefile and apply encryption, ensuring that your infrastructure tsate is both secure and recoverable.

### Terraform Workflows
1. `terraform init`: 
- Used to initialise a working directory containing terraform config files
- This is the first command that should be run after writing a new Terraform configuration
- Download providers
- Configures the backend for your terraform state file (.tfstate)

2. `terraform validate`:
- Validates the terraform configuration files in that responsive directory to ensure that they are syntactically valid and internally consistent

3. `terraform plan`: 
- Creates an execution plan
- Terraform performs a refresh and determines what actions are necessary to achieve the desired state specified in teh configuration files

4. `terraform apply`:
- Used to apply the changes required to reach the desired state of the configuration
- By default, apply scans the current directory for the configuration and applies the changes appropriately

5. `terraform destory`:
- Used to destory the Terraform managed infrastructure
- This will ask for confirmation before destroying

### Variables
Variables allow you to write cleaner, more dynamic code, making it easier to manage different environments and set ups. 

Variables are a way in terraform to parameterise your configuration, making them more dynamic and reusable. Instead of hardcoding values like instance types, AMIs or region names directly into your config files, you can define these values as variables. This allows you to change them easily without modifying the core configuration. To use them in terraform you first need to define them. 

#### Input Vairables
Input variables are the most common type of variables in Terraform. They allow you to parameterise your terraform configurations, which makes them more dynamic and reusable. 

You define input variables to recieve value from the user, command line or variable files, and then use those values in your terraform configuration. 

```hcl
variable "image_id" {
    type = string
}
```

Has the keyword `variable` at the start and is followed by a labael which is the name of your variable. 

##### terraform.tfvars
The best practice for input variables is to use a terraform.tfvars file. 

#### Local Variable
These allow you to simplify your terraform configurations by centralising values that you use repeatedly, making your code easier to manage and understand. 

Local Variables:
```hcl
Locals {
    ami_id = "ami-12o33434dcsad8"
}

Resource "aws_instance" "first" {
    instance_type = "t2.micro"
    Ami = local.ami_id
    Tags = {
        Name = "helloworld"
    }
}
```

Unlike input variables, which are meant to be provided by users, local variables are internal to the terraform configuration. They help you reduce redundency and keep your code dry. 

#### Output Variable
These are used to display value safter your entire terraform apply has run and been completed. These could be IDs, IP addresses or other important information about your infrastructure. They are particularly useful fo rpassing information to other configurations, autonation tools, or even just displaying them for your own reference.

```hcl
Output "instance_public_ip" {
    description = "The public IP address of the EC2 instance"
    Value = aws instance.first.public.ip
}
```
To define an output variable in terraform you use an Output block. Inside this block you specifiy the name of the output, the description (which is optional but always good practice) and the value you want to output. 

Best practices for output variables:
- use descriptive names
- document your outputs
- use outputs for critical information
- secure sensitive outputs

#### Vairable Hierarchy
The lowest priority is Default Values. If no other value is specified in any one of the other three options in the hierarchy, terraform will use the default value which is defined in the variable block. 

Next is the .tfvars files. Terraform looks for these .tfvars files, this file is specified using the -var or -file flag. So typically when you are running a terraform apply, you would use the -var or -file flag in order to define values for multiple variables in a single place. This is commonly applied when using modules. 

Next is the TF_VARS Envinrmonment variables. Terraform can use env variables to set the value of a variable and this is prefixed with the TF_VAR.

The highest precedence goes to Command Line Flags. Its run using the -var flag. 

#### Types of Variables
In terraform primitive types are the simple individual values, while complex types are a combination of values. 

Primitive types:
- string
- number
- bool

Complex types:
- list
- map
- object

### Modules
A module is essentially a collection of configuration files that are grouped together in order to serve a specific process. This is like a blueprint for building a simple piece of infrastructure. By default any terraform configuration in a folder is treated as if it is its own module, often called the root module. 

The four reasons we use modules:
- Reusability
- Organisation
- Consistency
- Collaboration

Modules allow you to build reusable infrastructure components that you can use across different environments, projects and cross team colloboration. 

Modules areimportant because they let us package and reuse our infrastructure code. You can define the infrastructure once and then you could use that module in multiple projects or environments. 

#### What makes a good module?
A good module should be flexible, well documented, and easy to use. 

Attributes of a good module:
- Simplicity
- Doccumentation
- Reusability
- Output Values

Modules should expose useful outputs that other parts of your terraform configuration can consume. For example, if you are creating a module that is used to create EC2 instances, it should simply be able to output the instance ID or public IP.

Documentation meaning including a README or comments that explain how to use the module. It's inputs, outputs and any importnat details about it and how it works. 

You also want to avoid hard coding things. 

Modularity: Keeping modules focused on a single responsibility

Testing and versioning is also very important.