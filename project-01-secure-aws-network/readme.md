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

## Architecture

coming soon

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
