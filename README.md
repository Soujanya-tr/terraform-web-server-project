# Terraform Web Server Project

This project provisions a simple AWS EC2 web server using Terraform. It creates an EC2 instance, configures a security group, installs Apache using user data, and serves a basic web page.

## Project Overview

The purpose of this project is to demonstrate core Terraform concepts for interview and learning purposes.

## Features

- AWS provider configuration
- EC2 instance creation
- Security group with HTTP and SSH access
- Apache web server installation using user data
- Dynamic AMI lookup using a data block
- Default VPC and subnet lookup using data blocks
- Input variables
- Output values
- Local values and common tags
- Terraform module structure
- SSH access using an AWS key pair
- Terraform workspace support

Terraform Concepts Used
Provider
The AWS provider is used to create and manage AWS resources.
Data Blocks
Data blocks are used to fetch existing AWS resources such as:
Default VPC
Default subnets
Latest Amazon Linux AMI
Resources
The project creates:
EC2 instance
Security group
Variables
Variables are used to avoid hardcoding values such as:
AWS region
Instance type
Project name
SSH CIDR block
Key pair name
Outputs
Outputs display useful information after deployment:
EC2 instance ID
Public IP address
Website URL
SSH command
Modules
The EC2 web server code is placed inside a module to make the code reusable and organized.
Workspaces
Terraform workspaces can be used to separate environments such as:
default
dev
prod
Prerequisites
Before running this project, make sure you have:
AWS account
Terraform installed
AWS CLI configured
Existing AWS EC2 key pair
Required IAM permissions for EC2

## Architecture

```text
User Browser
    |
    | HTTP Port 80
    v
AWS EC2 Instance
    |
    | Apache Web Server
    v
Simple HTML Page


