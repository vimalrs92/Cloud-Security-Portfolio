# Project 01: AWS Secure Network Infrastructure

## Project Overview

Design and build a secure AWS network infrastructure
using AWs VPC.

The project demonstrates public and private subnet segmentation,
internet connectivity, security group controls, and a public web server
hosted on Amazon EC2.


project Objectives

- Create an isolated AWS VPC.
- Configure public and private subnets.
- Configure Internet Gateway.
- Implement secure routing.
- Configure AWS Security Groups.
- Apply cloud security best practices.

## AWS Services used
- Amazon VPC
- Subnets
- Internet Gateway
- Route Tables
- Security Groups
- AWS IAM
- AWS CloudTrail

## Tools
- Terraform
- AWS CLI
- GitHub
- Visual Studio Code

## Network Architecture

<img width="374" height="359" alt="image" src="https://github.com/user-attachments/assets/e1eaae3f-2b4b-4491-b130-2009ff61568b" />



##EC2 Deployment

Component| Configuration
Instance Name| portfolio-public-web-01
Operating System| Amazon Linux 2023
Architecture| x86_64
Web Server| Nginx
Private IP| 10.0.0.12
Public IP| Dynamic public IPv4

##Validation and Testing

Test| Result
EC2 instance status checks| Passed (2/2)
Nginx service| Active (running)
Local HTTP test| Passed
Public HTTP access| Passed
Systems Manager Session| Connected

##Security Considerations

- Public and private subnet separation.
- HTTP and HTTPS ingress rules on the web security group.
- Application traffic restricted to the web security group on TCP 8080.
- No direct Internet Gateway route for the private subnet.
- Default Network ACL retained for this lab.

##Future Improvements

- Configure HTTPS using TLS certificates.
- Implement tighter outbound security group rules.
- Deploy a private application instance.
- Evaluate NAT Gateway requirements and costs.
- Introduce Terraform for repeatable infrastructure deployment.
- 
### VPC Configuration

| VPC Name | portfolio-secure-vpc |
| IPv4 CIDR | 10.0.0.0/26 |
| Public Subnet | 10.0.0.0/28 |
| Private Subnet | 10.0.0.16/28 |
| Internet Gateway | portfolio-igw |
| Public Route Table | portfolio-public-rt |
| Private Route Table | portfolio-private-rt |

### Routing

**Public subnet**
- Local VPC traffic: 10.0.0.0/26
- Internet traffic: 0.0.0.0/0 → Internet Gateway

**Private subnet**
- Local VPC traffic: 10.0.0.0/26
- No direct Internet Gateway route

### Security Groups
**portfolio-web-sg**
- HTTP (80): Public access
- HTTPS (443): Public access
**portfolio-app-sg**
- TCP (8080): Allowed from portfolio-web-sg

  ## Project Evidence

### Public Web Server Test

![Public Web Server Test](public-web-test.png)


## Security Controls
- Least privilege access.
- No unrestricted inbound access.
- Private subnet isolation.
- Secure AWS credentials.
- Infrastructure as Code.

## Deployment Status

Planning and documentation.

## Future Improvements

- CloudTrail monitoring.
- GuardDuty threat detection.
- IAM security auditing.
- Automated security scanning.
