# Labs

# Lab: [Lab 4 - Modules]

## Objective

The goal is to take the resources from previous labs and modularise it.

## Output

To do this I first created a directory called modules and moved the `ec2.tf` and `variables.tf` files into the modules directory. the reason why I moved these files only is because they are reusable components. I then had to make a new file called `main.t`f which calles the modules otherwise when you run terraform plan it will say to delete any of the existing resources as the state and desired files are not matching.


## What I Learned

I learned how to implement modules and which types of files shoudl be modules and how to call them.

