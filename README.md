# 🌐 ⚡ Azure Infrastructure Terraform Landing Zone

[![Terraform Version](https://img.shields.io/badge/Terraform-1.0%2B-623CE4?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure Provider](https://img.shields.io/badge/AzureRM-v4.76.0-0089D6?style=for-the-badge&logo=microsoft-azure&logoColor=white)](https://registry.terraform.io/providers/hashicorp/azurerm/latest)
[![IaC Paradigm](https://img.shields.io/badge/Architecture-Modular--DataDriven-00C7B7?style=for-the-badge&logo=icloud&logoColor=white)](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

> 🏢 **Enterprise-Grade Infrastructure as Code**: A modular, reusable, and scalable **Azure Landing Zone** built with Terraform. Designed for dynamic provisioning of compute and networking stacks using `for_each` map iterations and dynamic `data` block bindings.

---

## 📌 Key Highlights & Features

- 🔄 **Dynamic `for_each` Provisioning**: Zero duplicate code! Pass map configurations in `terraform.tfvars` to dynamically provision 1 or 100+ resources instantly.
- 🔍 **Data-Driven Resource Lookup**: Modules utilize Terraform `data` blocks (`azurerm_subnet`, `azurerm_public_ip`, `azurerm_network_interface`) to dynamically fetch resource IDs without brittle state cross-references.
- 🏗️ **Clean Modular Architecture**: Seperate, single-responsibility child modules encapsulated under [`/modules`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/modules) for maximum reusability across environments (`Dev`, `Staging`, `Prod`).
- 🛡️ **Explicit Lifecycle Management**: Main root module enforces strict deployment ordering via `depends_on` chains to guarantee clean execution without race conditions.

---

## 🏗️ Infrastructure Architecture & Resource Flow

> [!NOTE]
> Resource creation follows a strict dependency hierarchy. Resource Groups and Virtual Networks form the baseline foundation before Subnets, Public IPs, Network Interfaces, and Linux Virtual Machines are bound together.

```mermaid
graph TD
    subgraph Azure_Landing_Zone ["🌩️ Azure Infrastructure Deployment Lifecycle"]
        style Azure_Landing_Zone fill:#0f172a,stroke:#38bdf8,stroke-width:2px,color:#fff
        
        RG["📂 azurerm_resource_group<br/>(Resource Groups)"]
        VNET["🌐 azurerm_virtual_network<br/>(Virtual Networks)"]
        PIP["🌐 azurerm_public_ip<br/>(Public IP Addresses)"]
        SNET["🔀 azurerm_subnet<br/>(Subnet Segments)"]
        NIC["🔌 azurerm_network_interface<br/>(NICs via Data Lookup)"]
        VM["💻 azurerm_linux_virtual_machine<br/>(Ubuntu Server 22.04 LTS)"]

        RG ==>|1. Provisions RG| VNET
        RG ==>|1. Provisions RG| PIP
        VNET ==>|2. Provisions Subnet| SNET
        SNET ==>|3. Data Lookup Subnet ID| NIC
        PIP ==>|3. Data Lookup Public IP ID| NIC
        NIC ==>|4. Data Lookup NIC ID| VM
    end
```

---

## 📂 Repository Structure

```tree
📦 Terraform-Landing-Zone
 ├── 📂 Environment/
 │   └── 📂 Dev/
 │       ├── 📜 main.tf               # 🎯 Root module orchestrator & module caller
 │       ├── 📜 provider.tf           # ⚡ AzureRM provider setup & feature flags
 │       ├── 📜 variable.tf           # 📥 Top-level map variable definitions
 │       ├── 📜 terraform.tfvars      # 📝 Dev environment concrete inputs
 │       └── 📄 terraform.tfstate     # 💾 Local deployment state file
 ├── 📂 modules/
 │   ├── 📂 azurerm_resource_group/   # 📁 Resource Group child module
 │   ├── 📂 azurerm_virtual_network/  # 📁 Virtual Network child module
 │   ├── 📂 azurerm_subnet/           # 📁 Subnet child module
 │   ├── 📂 azurerm_public_ip/        # 📁 Public IP child module
 │   ├── 📂 azurerm_network_interface/# 📁 NIC child module (Subnet & PIP Data Lookup)
 │   └── 📂 azurerm_virtual_machine/  # 📁 Linux VM child module (NIC Data Lookup)
 └── 📜 README.md                     # 📖 Project Documentation
```

---

## 🛠️ Module Directory Specifications

| Icon | Component Module | Target Azure Resource | Key Input Variable | Data Block Resolvers |
| :---: | :--- | :--- | :--- | :--- |
| 📂 | [`azurerm_resource_group`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/modules/azurerm_resource_group/main.tf) | `azurerm_resource_group` | `var.rgs` | N/A |
| 🌐 | [`azurerm_virtual_network`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/modules/azurerm_virtual_network/main.tf) | `azurerm_virtual_network` | `var.vnets` | N/A |
| 🔀 | [`azurerm_subnet`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/modules/azurerm_subnet/main.tf) | `azurerm_subnet` | `var.subnets` | N/A |
| 🌍 | [`azurerm_public_ip`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/modules/azurerm_public_ip/main.tf) | `azurerm_public_ip` | `var.public_ip` | N/A |
| 🔌 | [`azurerm_network_interface`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/modules/azurerm_network_interface/main.tf) | `azurerm_network_interface` | `var.nics` | `data.azurerm_subnet`<br/>`data.azurerm_public_ip` |
| 💻 | [`azurerm_virtual_machine`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/modules/azurerm_virtual_machine/main.tf) | `azurerm_linux_virtual_machine` | `var.vms` | `data.azurerm_network_interface` |

---

## 📋 Prerequisites & Tools

> [!IMPORTANT]
> Ensure you have an active Azure Subscription with **Contributor** or **Owner** role assigned before deploying.

- 🛠️ **[Terraform CLI](https://developer.hashicorp.com/terraform/downloads)** `v1.0.0+`
- ⚡ **[Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli)** `v2.40.0+`
- 🔑 **Azure Account Credentials** (`az login`)

---

## ⚙️ Configuration & Sample Variables

All environment-specific parameters are specified in [`terraform.tfvars`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/Environment/Dev/terraform.tfvars).

```hcl
# 📂 1. Resource Groups
rgs = {
  rg1 = {
    name     = "rg-tanuj"
    location = "centralindia"
  }
}

# 🌐 2. Virtual Networks
vnets = {
  vnet1 = {
    vnet_name     = "vnet-tanuj"
    location      = "centralindia"
    rg_name       = "rg-tanuj"
    address_space = ["10.0.0.0/16"]
  }
}

# 🔀 3. Subnets
subnets = {
  subnet1 = {
    subnet_name      = "frontend-subnet"
    rg_name          = "rg-tanuj"
    vnet_name        = "vnet-tanuj"
    address_prefixes = ["10.0.1.0/24"]
  }
  snet2 = {
    subnet_name      = "backend-subnet"
    rg_name          = "rg-tanuj"
    vnet_name        = "vnet-tanuj"
    address_prefixes = ["10.0.2.0/24"]
  }
}

# 🌍 4. Public IPs
public_ip = {
  pip1 = {
    public_ip_name      = "pip-tanuj-frontend-vm"
    resource_group_name = "rg-tanuj"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

# 🔌 5. Network Interfaces
nics = {
  nic1 = {
    nic_name    = "frontend-vm-nic"
    rg_name     = "rg-tanuj"
    location    = "centralindia"
    vnet_name   = "vnet-tanuj"
    subnet_name = "frontend-subnet"
    pip_name    = "pip-tanuj-frontend-vm"
  }
}

# 💻 6. Linux Virtual Machines
vms = {
  vm1 = {
    nic_name        = "frontend-vm-nic"
    vm_name         = "frontend-vm"
    rg_name         = "rg-tanuj"
    location        = "centralindia"
    vnet_name       = "vnet-tanuj"
    subnet_name     = "frontend-subnet"
    public_ip_name  = "pip-tanuj-frontend-vm"
    vm_size         = "Standard_DC1ds_v3"
    admin_username  = "devopsadmin"
    admin_password  = "Tanuj@12345"
  }
}
```

---

## 🚀 Step-by-Step Deployment Workflow

### 🔑 Step 1: Authenticate with Azure
```bash
az login
```

### 📁 Step 2: Navigate to Environment Target Directory
```bash
cd Environment/Dev
```

### ⚙️ Step 3: Initialize Terraform Working Directory
```bash
terraform init
```

### 🔍 Step 4: Generate & Inspect Execution Plan
```bash
terraform plan
```

### 🚀 Step 5: Provision Azure Infrastructure
```bash
terraform apply -auto-approve
```

### 🧹 Step 6: Teardown / Destroy Infrastructure
```bash
terraform destroy -auto-approve
```

---

## 🛡️ Production & Security Best Practices

> [!WARNING]
> **Secrets Management**: Never commit hardcoded administrator passwords (`admin_password`) to source control. Use **Azure Key Vault**, environment variables (`TF_VAR_*`), or secure parameter files (`*.auto.tfvars`).

> [!TIP]
> **Remote State Storage**: For team environments, replace local `terraform.tfstate` with an Azure Blob Storage remote backend inside [`provider.tf`](file:///c:/Users/dell/Documents/Projects/terraform/14th_Aug/Terraform-Landing-Zone/Environment/Dev/provider.tf):
> ```hcl
> terraform {
>   backend "azurerm" {
>     resource_group_name  = "rg-terraform-state"
>     storage_account_name = "sttfstate2026"
>     container_name       = "tfstate"
>     key                  = "dev.landingzone.tfstate"
>   }
> }
> ```

---

## 👤 Author & Maintainer

<div align="left">
  <table>
    <tr>
      <td width="100" align="center">👨‍💻</td>
      <td>
        <strong>Tanuj</strong><br/>
        <em>Infrastructure & DevOps Engineer</em><br/>
        ⚡ Specializing in Azure Cloud Infrastructure & Automated Terraform Deployments
      </td>
    </tr>
  </table>
</div>
