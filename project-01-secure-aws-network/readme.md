# Project 02: AWS Security Monitoring

## Project Overview
Build an AWS security monitoring environment using Terraform.

## Architecture
- AWS CloudTrail – records account activity.
- Amazon S3 – stores encrypted CloudTrail logs.
- Amazon CloudWatch Logs – centralises audit logs.
- Amazon GuardDuty – detects suspicious activity.
- Amazon EventBridge – captures GuardDuty findings.
- Amazon SNS – provides security alert notifications.

## Security Controls
- S3 public access blocked.
- S3 server-side encryption enabled.
- S3 bucket versioning enabled.
- CloudTrail log file validation enabled.
- CloudWatch log retention configured.
- GuardDuty threat detection enabled.
- EventBridge security alert rule configured.

## Infrastructure as Code
Terraform manages the AWS resources.

## Deployment Status
Terraform configuration prepared. Deployment and validation pending.

## Future Improvements
- Configure SNS email subscriptions.
- Add automated security response.
- Create CloudWatch dashboards.
- Implement multi-account monitoring.
