# Azure Administrator Hands-On Labs

A hands-on collection of **Microsoft Azure administration and cloud engineering** labs. Each folder is self-contained: you create real Azure resources, explore how they behave, and then clean them up. The material is organized as a practical reference for operating Azure through the portal, PowerShell, the Azure CLI, ARM templates, and code deployments.

> Run the labs in a **sandbox / practice subscription**, not in production.

---

## About this repository

This repository is a curated set of Azure administration labs and reference material. Each folder focuses on a specific service or capability and can be run and studied independently. Everything is hands-on — resources are created, verified, and torn down — so the repository doubles as a working reference when building and operating Azure environments.

Set up your tooling first, then follow the suggested walkthrough order below. Because the labs are independent, you can also jump straight to the topic you need.

## What these labs cover

- Navigating subscriptions, resource groups, and regions with the **Azure CLI** and **Az PowerShell**.
- Creating and configuring **Virtual Machines**, **availability sets**, and **availability zones**.
- Designing **virtual networks**, subnets, NSGs, and **Application Security Groups**.
- Building connectivity and security services: **Load Balancer**, **Application Gateway + WAF**, **Bastion**, **VPN Gateway**, **VNet peering**, **private endpoints**, **service endpoints**, and **user-defined routes (UDR/NVA)**.
- Working with **Storage Accounts** (blobs, queues, tables, lifecycle policies, redundancy).
- Deploying **Web Apps** and **App Service** environment configuration.
- Packaging and running a **container** image with **Azure Container Registry (ACR)**.
- Automating deployments with **ARM templates** and parameter files.
- Applying governance with **Azure Policy**.

---

## Repository structure

```
Azure468/
│
├── azure-cli/                # Azure CLI labs (login, subscriptions, storage, Key Vault)
├── azure-powershell/         # Az PowerShell labs (module setup, storage + Key Vault, storage + VNet)
├── scripts/                  # Core PowerShell labs (VMs, storage, networking, web apps, policy)
│   └── networking/           # Networking deep-dives (see the lab catalog below)
│
├── AzureARM/                 # ARM template & parameter-file labs
├── azure-policy/             # Azure Policy examples, commands, and compliance blueprint
├── azure-storage/            # Storage redundancy reference + static website sample
│
├── azure-webapp/             # ASP.NET Core Minimal API (deploy target for Web App labs)
├── azweb-envs/               # App Service environment-variable demo + publish commands
├── azure-container/          # Python FastAPI app + Dockerfile (ACR / container labs)
│
├── curriculum/               # Course curriculum reference (PDF)
├── urls.txt                  # Related reference links
└── README.md                 # This guide
```

Build artifacts (`bin/`, `obj/`, `publish/`) and Python caches are ignored by `.gitignore`. You can safely rebuild them.

---

## Before you start

### Prerequisites

| Tool | Needed for | Notes |
| --- | --- | --- |
| An Azure subscription | All Azure labs | A free/pay-as-you-go or sandbox subscription works. |
| PowerShell 7+ | PowerShell labs | `pwsh` |
| Az PowerShell module | PowerShell labs | `Install-Module Az -Scope CurrentUser` |
| Azure CLI (`az`) | CLI labs | https://learn.microsoft.com/cli/azure/install-azure-cli |
| .NET 10 SDK | Web App / App Service samples | `dotnet --version` |
| Docker | Container lab | Docker Desktop or an Azure Cloud Shell with ACR access |
| Python 3.11 | Running the FastAPI sample locally | Optional if using Docker |

### First-time setup

Install the tools you need, then sign in once:

```powershell
# PowerShell
Install-Module Az -Scope CurrentUser -Repository PSGallery -Force
Connect-AzAccount

# Azure CLI
az login
az account list --output table
az account set --subscription "<your-subscription-name-or-id>"
```

### Set your own values before running a lab

The scripts use **placeholder values** that you must replace with your own:

- `"Tenant-Id"` and `"Subscription-Id"` — your tenant and subscription identifiers.
- Resource names, regions, and passwords are **demo values**.

Open the script first and edit these values. Most labs use `centralindia` or `eastus`; pick a region close to you and use it consistently.

> Some scripts include hard-coded demonstration passwords. These are for lab convenience only — never reuse them for real workloads.

---

## Suggested walkthrough order

Work through the modules in order the first time. Each module builds on the vocabulary of the previous one.

1. **Get comfortable with the tools** — `azure-cli/demo.ps1`, `azure-powershell/az-powershell-demo.ps1`.
2. **Resource groups and storage basics** — `scripts/azure-storageaccount.ps1`, `azure-cli/cli-storage-kv.ps1`, `azure-powershell/az-storage-kv.ps1`.
3. **Compute** — `scripts/AzureVM-Windows.ps1`, then availability zones (`AzureVM-With Zone.ps1`, `AzVMWithLoopforZones.ps1`) and availability sets (`AzVM-AvailabitySet.ps1`).
4. **Networking core** — start with Application Security Groups (`scripts/applicationsecuritygroup.ps1`), then the `scripts/networking/` labs.
5. **Storage depth** — queues, tables, lifecycle policies, and redundancy (`scripts/Azstoragequeue.ps1`, `scripts/azstoragetable.ps1`, `scripts/storageaccount-lifecyclepolicy.ps1`, `scripts/azcopycommands.ps1`, `azure-storage/`).
6. **Web Apps and App Service** — `scripts/Azwebapp-create.ps1`, then deploy the samples in `azure-webapp/` and `azweb-envs/`.
7. **Containers** — `azure-container/` with ACR.
8. **Infrastructure as Code** — `AzureARM/`.
9. **Governance** — `azure-policy/`.

---

## Lab catalog

### CLI and PowerShell fundamentals

| File | What you learn |
| --- | --- |
| `azure-cli/demo.ps1` | `az login`, listing/setting subscriptions, inspecting account and locations. |
| `azure-cli/cli-storage-kv.ps1` | Create a resource group, storage account, and Key Vault; store a secret with the CLI. |
| `azure-powershell/az-powershell-demo.ps1` | Check the Az module version, install, and update it. |
| `azure-powershell/az-storage-kv.ps1` | Same storage + Key Vault flow using Az PowerShell (`Connect-AzAccount`, `Set-AzContext`). |
| `azure-powershell/az-storage-vnet.ps1` | Create a storage account and a virtual network with Az PowerShell. |

### Compute (Virtual Machines)

| File | What you learn |
| --- | --- |
| `scripts/AzureVM-Windows.ps1` | End-to-end Windows VM: VNet, subnet, public IP, NIC, NSG, and VM. |
| `scripts/AzureVM-With Zone.ps1` | Deploy a VM pinned to an availability zone. |
| `scripts/AzVMWithLoopforZones.ps1` | Loop to deploy VMs across multiple availability zones. |
| `scripts/AzVM-AvailabitySet.ps1` | Put VMs into an availability set for fault-domain redundancy. |
| `scripts/applicationsecuritygroup.ps1` | Group NICs with an Application Security Group for NSG rules. |

### Networking (`scripts/networking/`)

Each subfolder contains a lab script and a `.tldr` diagram/notes file.

| Folder | Topic |
| --- | --- |
| `loadbalancer/` | Azure Load Balancer with a backend pool of web VMs. |
| `applicationgateway/` | Application Gateway with web app backends. |
| `applicationgateway/waf/` | Application Gateway with a Web Application Firewall policy. |
| `bastion/` | Azure Bastion for secure VM access without public IPs. |
| `vpngateway/` | Point-to-Site VPN Gateway. |
| `dns/publicdns/` | Public DNS zone with a Windows VM running IIS. |
| `privateendpoint/` | Private endpoint to a PaaS service over a private IP. |
| `serviceendpoints/` | Service endpoints to restrict access to Azure services from a subnet. |
| `udr/` | User-defined routes with an NVA (run `deploy.ps1`, then `enable-nva.ps1`). |
| `vnetpeering/` | Regional (`regional-peering.ps1`) and global (`global-peering.ps1`) VNet peering. |

Reference overview: `scripts/networking/Azure Networking.tldr`.

### Storage

| File | What you learn |
| --- | --- |
| `scripts/azure-storageaccount.ps1` | Create a StorageV2 account with `Standard_LRS`. |
| `scripts/Azstoragequeue.ps1` | Create a queue and send a message payload. |
| `scripts/azstoragetable.ps1` | Create a table and insert structured entity data. |
| `scripts/storageaccount-lifecyclepolicy.ps1` | Apply a lifecycle management policy with `az storage account management-policy`. |
| `scripts/policy.json` | Lifecycle rules (tier to cool/cold, delete) used by the lifecycle lab. |
| `scripts/azcopycommands.ps1` | Copy data to/from Blob Storage with AzCopy. |
| `azure-storage/Azure redundancy.xlsx` | Reference table of Azure Storage redundancy options. |
| `azure-storage/staticwebsite/` | Static website (`index.html`, `styles.css`, `script.js`). |

> `storageaccount-lifecyclepolicy.ps1` references `policy.json` with an absolute path by default. Pass `-PolicyFile` or update the path to match your machine.

### Web Apps and App Service

| File / folder | What you learn |
| --- | --- |
| `scripts/Azwebapp-create.ps1` | Create a resource group, App Service plan, and Web App, then deploy custom HTML. |
| `azure-webapp/` | ASP.NET Core Minimal API (`.NET 10`) with `/weatherforecast` and Swagger UI. |
| `azweb-envs/EnvironmentDemo/` | Read `APP_NAME`, `APP_ENV`, and `WELCOME_MESSAGE` from configuration/environment variables. |
| `azweb-envs/publishcommands.sh` | `dotnet publish` and zip the output for deployment. |

### Containers

| File | What you learn |
| --- | --- |
| `azure-container/app.py` | FastAPI app with `/` and `/health` endpoints. |
| `azure-container/Dockerfile` | Container image definition. |
| `azure-container/requirements.txt` | Python dependencies. |
| `azure-container/dockerpushcommands.sh` | Log in to ACR and build/push the image with `az acr build`. |

### Infrastructure as Code (ARM)

| File | What you learn |
| --- | --- |
| `AzureARM/main.json` | Template with a storage account, Key Vault, and more. |
| `AzureARM/mainwithparamters.json` | Parameterized template. |
| `AzureARM/functions-demo.json` | ARM template functions demonstration. |
| `AzureARM/dev-parameterfile.json` | Dev parameter values. |
| `AzureARM/prod-parameterfile.json` | Prod parameter values (different SKUs). |
| `AzureARM/deploy.ps1` | `New-AzResourceGroupDeployment` with a parameter file. |
| `AzureARM/notes.txt` | Quick reference for parameters, variables, and template functions. |

### Governance

| File | What you learn |
| --- | --- |
| `azure-policy/AzurePowershellcommands.txt` | `Connect-AzAccount`, policy alias discovery with `Get-AzPolicyAlias`. |
| `azure-policy/AzPolicy.json.txt` | Example policy JSON. |
| `azure-policy/Azure Policy Compliance Blueprint.png` | Visual overview of policy compliance. |

---

## Running a lab (general flow)

1. **Read the script** you are about to run, end to end.
2. **Set your values** — tenant, subscription, region, and resource names.
3. **Confirm your context** so resources land in the right subscription:
   ```powershell
   Get-AzContext
   az account show --output table
   ```
4. **Run the script** from the repository root, for example:
   ```powershell
   ./scripts/AzureVM-Windows.ps1
   ```
5. **Verify** in the Azure portal (or with `Get-AzResource -ResourceGroupName <rg>`).
6. **Clean up** when you are done (see below).

The labs under `scripts/networking/udr/` run in two steps:

```powershell
./scripts/networking/udr/deploy.ps1       # build VNet, subnets, VMs
./scripts/networking/udr/enable-nva.ps1   # enable IP forwarding and add routes
```

---

## Run the application samples locally

### ASP.NET Core weather API

Requires the .NET 10 SDK.

```powershell
cd azure-webapp
dotnet run
```

Open the URL printed by `dotnet run`; `/weatherforecast` returns sample data and `/swagger` opens the API documentation.

### ASP.NET Core environment demo

Requires the .NET 10 SDK.

```powershell
cd azweb-envs/EnvironmentDemo
$env:APP_NAME = "Local demo"
$env:APP_ENV = "Development"
$env:WELCOME_MESSAGE = "Hello from my local environment"
dotnet run
```

Defaults live in `appsettings.json`; environment variables override them. Use this sample to practice **App Service application settings** in the portal.

### Python container sample

With Docker:

```powershell
docker build -t azure468-python-demo ./azure-container
docker run --rm -p 8000:8000 azure468-python-demo
```

Open `http://localhost:8000/` for the sample response or `http://localhost:8000/health` for the health check. To run without Docker, install `azure-container/requirements.txt` in a Python 3.11 environment and start Uvicorn:

```powershell
uvicorn app:app --reload --app-dir azure-container --port 8000
```

### Static website

Open `azure-storage/staticwebsite/index.html` in a browser. It uses the adjacent CSS and JavaScript files.

---

## Cost, cleanup, and safety

- Labs that create **VMs, public IPs, App Service plans, VPN gateways, Application Gateways, or load balancers** can incur charges. Stop or delete them when finished.
- Delete a lab's resource group when you are done — this removes everything the lab created:
  ```powershell
  Remove-AzResourceGroup -Name "<resource-group-name>" -Force
  # or
  az group delete --name "<resource-group-name>" --yes
  ```
- **Never** store real credentials or secrets in scripts. Replace demo passwords with secure input (`Get-Credential`) or a secret store such as Key Vault.
- These are **educational examples, not production-ready templates**. Review every resource-creation and deletion command before running it, and restrict network access to trusted sources.
- Work only in a subscription you are allowed to modify.

---

## Troubleshooting

| Symptom | Try this |
| --- | --- |
| `Connect-AzAccount` fails | Check your tenant ID and internet/proxy settings. Run `Connect-AzAccount -TenantId "<tenant-id>"`. |
| Resources created in the wrong subscription | Run `Set-AzContext -SubscriptionId "<id>"` or `az account set --subscription "<id>"`. |
| Name already taken (storage/Key Vault/web app) | These names must be globally unique — change the name or use the script's random suffix. |
| `The term 'New-Az...' is not recognized` | Install/import the Az module: `Install-Module Az -Scope CurrentUser`. |
| Quota or region error | Try a different region or VM size allowed in your subscription. |
| Lifecycle policy script cannot find `policy.json` | Pass `-PolicyFile` or update the default path to your local `scripts/policy.json`. |
| Deployment fails on a parameter file | Confirm the parameter names match `mainwithparamters.json`. |

---

## Additional resources

- Azure documentation: https://learn.microsoft.com/azure/
- Azure CLI reference: https://learn.microsoft.com/cli/azure/
- Az PowerShell reference: https://learn.microsoft.com/powershell/azure/
- See `urls.txt` for related diagrams and links used with these labs.
- `curriculum/Azure_Administrator_Cloud_Engineer.pdf` contains the course curriculum reference.
