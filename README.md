# Azure 3-Tier Infrastructure as Code (Bicep)

This project demonstrates how to deploy a **3-tier architecture in Microsoft Azure using Infrastructure as Code (IaC)** with **Bicep templates and Azure CLI**.

The infrastructure is deployed using modular Bicep files and includes networking, security groups, a web server VM, and automated Apache installation.

---

# Architecture

The deployment creates a basic 3-tier layout:

Internet
↓
Public IP
↓
Web VM (Apache)
↓
Virtual Network
• Web Subnet
• App Subnet
• DB Subnet

---

# Project Structure

```
azure-3tier-iac-bicep
│
├── bicep
│   ├── main.bicep
│   ├── 01-network-foundation.bicep
│   ├── 02-network-and-nsgs.bicep
│   ├── 03-network-security-complete.bicep
│   │
│   └── modules
│       ├── network.bicep
│       ├── security.bicep
│       ├── webvm.bicep
│       └── apache-extension.bicep
│
├── screenshots
│
└── README.md
```

---

# Bicep Templates

This project includes multiple Bicep templates to show the progression of the deployment:

* `01-network-foundation.bicep` – deploys the virtual network and subnets
* `02-network-and-nsgs.bicep` – adds Network Security Groups
* `03-network-security-complete.bicep` – adds security rules and subnet associations
* `main.bicep` – final working template for the current deployment stage

For security reasons, the admin IP is passed as a deployment parameter and is **not hardcoded** in the Bicep template.

---

# Technologies Used

* Microsoft Azure
* Azure CLI
* Bicep (Infrastructure as Code)
* Ubuntu Linux
* Apache Web Server
* Network Security Groups

---

# Infrastructure Components

### Virtual Network

```
vnet-3tier-iac
```

Address space

```
10.1.0.0/16
```

Subnets

| Tier     | Subnet      |
| -------- | ----------- |
| Web      | 10.1.1.0/24 |
| App      | 10.1.2.0/24 |
| Database | 10.1.3.0/24 |

---

# Network Security

Each tier is protected by a Network Security Group:

| NSG     | Purpose                                   |
| ------- | ----------------------------------------- |
| nsg-web | Controls access to the web server         |
| nsg-app | Controls traffic to the application layer |
| nsg-db  | Controls database tier traffic            |

Example rules include:

* HTTP from Internet
* SSH restricted to administrator IP
* Controlled communication between tiers

---

# Compute Layer

A Linux VM is deployed for the web tier.

```
vm-web-01-iac
```

VM configuration:

* Ubuntu 22.04
* Standard_B1s
* Public IP attached
* Apache installed automatically

---

# Automated Server Configuration

Apache is installed using an **Azure VM Custom Script Extension** defined in Bicep.

During deployment the extension runs:

```
apt-get update
apt-get install apache2 -y
systemctl enable apache2
systemctl start apache2
```

A simple webpage is created to verify the installation.

---

# Deployment

Create the resource group

```
az group create \
--name rg-3tier-iac \
--location eastus
```

Deploy the infrastructure

```
az deployment group create \
--name deploy-modular-iac \
--resource-group rg-3tier-iac \
--template-file bicep/main.bicep \
--parameters adminIp='<YOUR-IP>/32' \
             adminUsername='azureuser' \
             adminPassword='<YourPassword>'
```

---

# Screenshots

## Resource Group

![Resource Group](screenshots/rg-iac-overview.png)

## Virtual Network

![VNet](screenshots/vnet-iac-overview.png)

## Subnets

![Subnets](screenshots/subnets-created.png)

## Web VM

![VM Overview](screenshots/iac-vm-web-01-overview.png)

## Apache Installation

![Apache Extension](screenshots/iac-vm-extension-apache.png)

## Web Server Running

![Web Server](screenshots/iac-web-server-1-page.png)

---

# Skills Demonstrated

* Infrastructure as Code (IaC)
* Azure Bicep template development
* Modular infrastructure design
* Azure networking architecture
* Secure parameterized deployments
* Automated VM configuration
* Azure CLI deployment workflows

---

# Future Improvements

Possible improvements:

* Add a second web VM
* Implement Azure Load Balancer
* Deploy application tier
* Deploy managed database
* Add Azure monitoring
