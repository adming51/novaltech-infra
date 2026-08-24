🚀 Novaltech Infra

Cloud Infrastructure • Terraform • DevOps Automation

Novaltech Infra is an Infrastructure as Code (IaC) project for designing, provisioning, and managing Microsoft Azure infrastructure using Terraform.

The project follows a modular, reusable, and automation-ready architecture and is being evolved toward a complete GitHub → Azure DevOps → Self-Hosted Agent CI/CD workflow.

☁️ Project Overview

The goal of this project is to build Azure infrastructure using reusable Terraform modules instead of defining every resource directly in a single configuration.

🎯 Key Objectives

🏗️ Build Azure infrastructure using Terraform

🧩 Create reusable Terraform child modules

🌍 Organize infrastructure by environment

🔐 Follow Infrastructure as Code and security best practices

🔄 Integrate infrastructure with CI/CD

🤖 Execute Terraform pipelines using a self-hosted Azure DevOps agent

📁 Project Structure

novaltech-infra/
│
├── 📂 environment/
│   ├── provider.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│   ├── test.tf
│   └── ...
│
├── 📂 modules/
│   ├── 📦 azure_linux_vm/
│   ├── 🛡️ azure_nsg/
│   ├── 🌐 azure_public_ip/
│   ├── 📦 azure_resource_group/
│   ├── 🔗 azure_subnet/
│   └── 🌎 azure_virtual_network/
│
├── 📄 README.md
└── 📄 .gitignore

🧩 Terraform Modules

The infrastructure is divided into reusable Terraform modules.

Module

Purpose

📦 azure_resource_group

Creates Azure Resource Groups

🌎 azure_virtual_network

Creates Azure Virtual Networks

🔗 azure_subnet

Creates Azure Subnets

🛡️ azure_nsg

Creates Network Security Groups

🌐 azure_public_ip

Creates Public IP addresses

🖥️ azure_linux_vm

Creates Linux Virtual Machines

This modular approach makes infrastructure easier to reuse, maintain, scale, and troubleshoot.

🛠️ Technology Stack

Technology

Purpose

☁️ Microsoft Azure

Cloud platform

🏗️ Terraform

Infrastructure as Code

📜 HCL

Terraform configuration language

🔀 Git

Version control

🐙 GitHub

Source code management

🔄 Azure DevOps

CI/CD automation

🤖 Self-Hosted Agent

Pipeline execution

🧠 Architecture Principles

This project follows the following principles:

🧩 Modularity — reusable infrastructure components

♻️ Reusability — avoid duplicating resource definitions

🌍 Environment separation — isolate environment-specific configuration

📜 Infrastructure as Code — infrastructure is defined as code

🔐 Security first — avoid committing secrets and sensitive state

🔄 Automation ready — designed for CI/CD integration

📈 Scalability — architecture should support future infrastructure growth

⚙️ Prerequisites

Before using this project, install and configure:

☁️ An Azure subscription

🏗️ Terraform

🔀 Git

💻 PowerShell / Terminal

🔑 Appropriate Azure authentication

Verify Terraform:

terraform version

Verify Git:

git --version

🚀 Getting Started

1️⃣ Clone the repository

git clone https://github.com/<your-github-username>/novaltech-infra.git
cd novaltech-infra

2️⃣ Navigate to the environment

cd environment

3️⃣ Initialize Terraform

terraform init

4️⃣ Validate the configuration

terraform validate

5️⃣ Review the execution plan

terraform plan

6️⃣ Apply the infrastructure

terraform apply

7️⃣ Destroy resources when no longer required

terraform destroy

🔐 Security & Sensitive Files

Terraform generates local files that should not be committed to source control.

🚫 Do not commit:

.terraform/
*.tfstate
*.tfstate.*
*.tfvars
*.tfvars.json
*.tfplan

✅ Safe to commit

.terraform.lock.hcl
*.tf
README.md
.gitignore

⚠️ Never commit Azure credentials, client secrets, passwords, private keys, or other sensitive information.

For production workloads, use a remote Terraform backend and a secure secret-management solution.

🔄 CI/CD Roadmap

The project is being integrated with Azure DevOps for automated Terraform execution.

🏗️ Target CI/CD Flow

🐙 GitHub
    │
    │ Source Code
    ▼
🔄 Azure DevOps
    │
    │ Pipeline
    ▼
📋 Azure Pipeline
    │
    ▼
📦 Novaltech-Pool
    │
    ▼
🤖 Novaltech-Agent-01
    │
    ▼
💻 Self-Hosted Windows Laptop
    │
    ├── terraform init
    ├── terraform validate
    ├── terraform plan
    └── terraform apply

🗺️ Project Roadmap

✅ Completed

🧩 Terraform modular structure

☁️ Azure resource modules

🐙 GitHub repository setup

🤖 Azure DevOps self-hosted agent

📦 Custom Novaltech-Pool

💻 Novaltech-Agent-01

🚧 In Progress

🔗 GitHub → Azure DevOps integration

📋 Azure DevOps YAML pipeline

🏗️ Terraform CI validation

🔍 Automated Terraform plan

🚀 Automated Terraform deployment

🔮 Future Enhancements

🗄️ Remote Terraform state

🔐 Secure secret management

🌍 Multiple environments — Dev / Stage / Prod

👥 Pipeline approvals

🛡️ Security scanning

📊 Infrastructure monitoring

🔄 Advanced CI/CD workflows

💡 Learning Focus

This project is also being used as a practical Cloud & DevOps engineering lab.

The learning approach is:

Manual First → Understand → Automate → Scale

The objective is not just to write Terraform or YAML, but to understand how:

Source Control
      ↓
Authentication
      ↓
Authorization
      ↓
CI/CD Pipeline
      ↓
Agent Pool
      ↓
Self-Hosted Agent
      ↓
Infrastructure

work together in a real-world DevOps workflow.

👨‍💻 Project

Novaltech Labs

Building cloud infrastructure with automation, modularity, and engineering discipline.

⭐ If you find this project useful, consider giving the repository a Star.