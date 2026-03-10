# Enterprise AWS Landing Zone - Terraform

This repository showcases a professional-grade AWS Landing Zone implementation using Terraform. It follows the AWS Well-Architected Framework and enterprise best practices for multi-account management, security, and networking.

## 🏗️ Architecture Overview

The infrastructure is divided into logical layers to reduce blast radius and manage dependencies:

- **Bootstrap**: Sets up the remote state backend (S3 & DynamoDB) with KMS encryption.
- **Org Management**: Configures AWS Organizations, OUs (Security, Infrastructure, Workloads), and Service Control Policies (SCPs).
- **Network**: Implements a Hub-and-Spoke networking model using **AWS Transit Gateway** and VPCs with **private subnets only**.
- **Security**: Centralizes logging (CloudTrail/Config) in a dedicated account and enables **GuardDuty** and **Security Hub** across the organization.

## 🚀 Key Features

- **Multi-Account**: Automated account creation and OU partitioning.
- **Zero Public Exposure**: VPCs are designed with no public subnets; all traffic is internal or via TGW.
- **Guardrails**: Service Control Policies (SCPs) to restrict regions and deny unauthorized actions.
- **GitOps Ready**: Integrated with **Atlantis** for automated `terraform plan` and `apply` on Pull Requests.
- **Modular Design**: Reusable VPC and TGW modules for consistency across workloads.

## 📂 Project Structure

```text
├── atlantis.yaml             # GitOps configuration
├── bootstrap/                # S3/DynamoDB Remote State
├── org-management/           # Organizations, Accounts, OUs, SCPs
├── network/                  # Transit Gateway, Hub-and-Spoke VPCs
├── security/                 # GuardDuty, Security Hub, IAM, Logging
└── modules/                  # Reusable Infrastructure Modules
    ├── vpc/
    └── tgw/
```

## 🛠️ Usage

1. **Bootstrap**: Run `terraform init/apply` in `/bootstrap` to create the state bucket.
2. **Organization**: Configure `org-management` to setup your AWS accounts.
3. **Networking**: Deploy the Hub and Spoke network in the management/shared account.
4. **Security**: Ensure compliance by deploying the security layer.

## 📋 Prerequisites

- AWS CLI configured with administrator permissions.
- Terraform v1.0+.

---
*Created as a demonstration of enterprise-level AWS architecture and infrastructure-as-code expertise.*
