# Building an Azure Web Server Using Terraform

A Terraform project that provisions a basic web server on **Microsoft Azure** as part of the **HUG Lagos/Ibadan Terraform Challenge**.

The project demonstrates using Infrastructure as Code (IaC) to deploy resources on a cloud platform (Azure).It makes use of Azure provider, variables, outputs, dependencies, and VM bootstrapping.

## 🏗️ Architecture

```text
Internet
   |
Public IP
   |
Network Interface
   |
Network Security Group
   |---- SSH : 22
   |---- HTTP: 80
   |
Public Subnet
   |
Azure VNet
   |
Ubuntu Linux VM
   |
Nginx
   |
Custom HTML Page
```

## 📁 Project Structure

```.
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars
└── user_data.sh
```

## 🛠️ Technologies and Resources
- Terraform
- Microsoft Azure
- AzureRM Provider
- Azure VNet & Subnet
- Network Security Group
- Azure Linux VM
- Ubuntu 22.04
- Nginx
- Bash

## 📋 Prerequisites
Install:
- Terraform
- Azure CLI
- An active Azure subscription
- An SSH key pair
- Authenticate with Azure and verify:
```
az login

az account show 
```
## ⚙️ Configuration
Update terraform.tfvars:
```
rg_name     = "hugRg"
rg_location = "West Europe"
vnet        = "hugVnet"
subnet      = "hugSubnet"
nsg_name    = "hugNsg"
nic         = "hugNic"
ip_name     = "public_ip"
vm_capacity = "Standard_B1s"
admin_name  = "your-username"
my_name     = "Firstname Lastname"
```

**Note:** Make sure the SSH public key referenced in the compute module exists on your machine.

## 🚀 Deployment

After writing the script and arranging it according to the project structure, implement the following terraform commands.

- Initialize Terraform:
```
alias tf="terraform"
tf init
```
- Format the configuration:
```
tf fmt -recursive
```
- Validate:
```
tf validate
```
- Review the deployment:
```
tf plan
```
- Apply:
```
tf apply
```
*The resources are provisioned on Azure*

!['VM_running'](./images/hug_Az.png)

## Connecting to the Webserver:
When the deployment is completw the werbserver IP and the URL is desplayed.
Open the returned URL on your browser:
```
webserver_ip = <PUBLIC_IP>
webserver_url = http://<PUBLIC_IP>
```
*The webserver is reachable*
!["webserver"](./images/hug_web.png)

## 🧹 Cleanup
To avoid incurring so much cost, remove (destroy) the resources using:
```
tf destroy
```
**Project built for the HUG Lagos/Ibadan Terraform Challenge.**