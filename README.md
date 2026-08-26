# Enterprise Multi-Cloud Terraform Landing Zone

[![Terraform CI](https://github.com/ojotosin/multi-cloud-landing-zone/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/ojotosin/multi-cloud-landing-zone/actions/workflows/terraform-ci.yml)
[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6-7B42BC?logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Foundation-232F3E?logo=amazonwebservices)](landing-zones/aws/foundation)
[![Azure](https://img.shields.io/badge/Azure-Foundation-0078D4?logo=microsoftazure)](landing-zones/azure/foundation)
[![GCP](https://img.shields.io/badge/GCP-Foundation-4285F4?logo=googlecloud)](landing-zones/gcp/foundation)

Deployable Terraform baseline for governed AWS, Azure, and Google Cloud foundations. The repository provides reusable organization-hierarchy and networking modules, separate cloud state boundaries, secure defaults, environment-ready compositions, CI validation, and infrastructure security scanning.

This is a foundation, not a single giant root module. Each cloud is initialized, planned, approved, and applied independently to limit blast radius and preserve native control-plane boundaries.

## Implemented capabilities

| Cloud | Hierarchy | Network foundation | Security and operations |
|---|---|---|---|
| AWS | Standard organizational units | Custom VPC, public/private subnets, zonal NAT, route tables | VPC flow logs, CloudWatch retention, optional KMS encryption, required tags |
| Azure | Platform, landing-zone, and sandbox management groups | Resource group, VNet, subnets, per-subnet NSGs | Private-endpoint policy control, service endpoints, optional Log Analytics |
| GCP | Security, infrastructure, workloads, and sandbox folders | Custom-mode VPC and regional subnets | Default-route removal, Private Google Access, flow logs, IAP SSH, logged firewall rules |

## Control-plane architecture

```mermaid
flowchart TB
    Engineer["Platform engineer"] --> Git["Pull request"]
    Git --> Gates["Format · Validate · Trivy"]
    Gates --> Approval["Cloud-specific approval"]

    Approval --> AWSState["AWS remote state"]
    Approval --> AzureState["Azure remote state"]
    Approval --> GCPState["GCP remote state"]

    AWSState --> AWS["AWS Organizations and VPC"]
    AzureState --> Azure["Azure management groups and VNet"]
    GCPState --> GCP["GCP folders and VPC"]
```

## Network architecture

```mermaid
flowchart LR
    Internet["Internet"] --> Edge["Cloud-native edge services"]
    Edge --> Public["Public or ingress tier"]
    Public --> Private["Private application tier"]
    Private --> Data["Private data tier"]
    Private --> Egress["Controlled egress"]
    Public -. telemetry .-> Logs["Central logging"]
    Private -. telemetry .-> Logs
    Data -. telemetry .-> Logs
```

The modules create the network foundation. Workload load balancers, firewalls, databases, compute, and private endpoints remain in workload or platform states rather than being coupled to the landing-zone state.

## Repository structure

```text
.
├── modules/
│   ├── aws/
│   │   ├── networking/
│   │   └── organizational-unit/
│   ├── azure/
│   │   ├── management-group/
│   │   └── networking/
│   └── gcp/
│       ├── folder/
│       └── networking/
├── landing-zones/
│   ├── aws/foundation/
│   ├── azure/foundation/
│   └── gcp/foundation/
├── environments/
├── docs/
├── .github/workflows/
├── CONTRIBUTING.md
└── SECURITY.md
```

## Requirements

- Terraform 1.6 or later
- AWS provider 5.x, AzureRM provider 4.x, and Google provider 6.x
- Cloud management-plane permissions only when hierarchy creation is enabled
- Pre-created, encrypted remote-state storage for the selected cloud
- Workload identity federation or another approved short-lived authentication mechanism

## Quick start

Choose one cloud foundation; do not run all three from the repository root.

```bash
cd landing-zones/aws/foundation
cp terraform.tfvars.example terraform.tfvars
cp backend.hcl.example backend.hcl
```

Replace example identifiers and CIDRs, then run:

```bash
terraform fmt -recursive
terraform init -backend-config=backend.hcl
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

Equivalent compositions are provided under `landing-zones/azure/foundation` and `landing-zones/gcp/foundation`.

## Authentication

Use short-lived credentials:

- AWS: GitHub OIDC to an IAM role, IAM Identity Center locally, or another approved federation method.
- Azure: federated workload identity for CI and Azure CLI authentication locally.
- GCP: Workload Identity Federation for CI and Application Default Credentials locally.

No module accepts access keys, client secrets, or service-account key files.

## Organization hierarchy safety

Hierarchy deployment is disabled by default in every foundation composition. Enable it only from the correct management account or tenant boundary after supplying the required parent identifier. Organizational changes can affect policy inheritance across many workloads and require a separately reviewed plan.

## CI and quality gates

Every Terraform pull request runs:

1. Recursive formatting verification.
2. Provider initialization without remote backends.
3. Validation of all six modules and all three cloud compositions.
4. Trivy configuration scanning that blocks high and critical findings.

Dependabot monitors GitHub Actions dependencies. See [CONTRIBUTING.md](CONTRIBUTING.md) for the module contract and review workflow.

## Enterprise operating model

- Maintain separate state per cloud, environment, and lifecycle boundary.
- Promote immutable module versions through environments.
- Require protected approvals for production applies and destroys.
- Test restrictive organization policies in a staging hierarchy before broad attachment.
- Schedule drift-detection plans and investigate out-of-band changes.
- Classify and tag resources for ownership, cost, environment, and data sensitivity.
- Treat state and plan artifacts as sensitive data.

See [Architecture Decisions](docs/ARCHITECTURE.md), [Operating Model](docs/OPERATIONS.md), and [Security Policy](SECURITY.md).

## Current scope and roadmap

The current release implements deployable hierarchy and networking foundations. Planned extension layers include:

- AWS SCPs, CloudTrail organization trails, Config aggregation, GuardDuty, Security Hub, and account vending
- Azure Policy initiatives, RBAC assignments, diagnostic settings, Virtual WAN, and subscription vending
- GCP organization policies, centralized log sinks, Security Command Center integration, Shared VPC service projects, and project vending
- OPA/Conftest policy tests, native Terraform tests, cost estimation, release automation, and generated module documentation

These layers should remain separate states so failure or replacement in one platform service cannot destabilize the entire organization.

## Cost and cleanup

NAT gateways, log ingestion, and analytics workspaces incur ongoing charges. Review cloud pricing and the Terraform plan before deployment. Destroy nonproduction networking when it is no longer needed, but do not destroy organization hierarchy or shared-state resources without an approved migration and recovery plan.

## Project summary

Designed and implemented an enterprise multi-cloud Terraform landing-zone baseline spanning AWS, Azure, and GCP, with reusable hierarchy and networking modules, secure defaults, separate state boundaries, governance metadata, CI validation, security scanning, remote-state patterns, and documented operating controls.
