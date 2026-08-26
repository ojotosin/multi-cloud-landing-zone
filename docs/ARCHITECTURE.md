# Architecture Decisions

```mermaid
flowchart TB
    Git["Version-controlled Terraform"] --> CI["Validation and security gates"]
    CI --> AWS["AWS organization and network state"]
    CI --> Azure["Azure hierarchy and network state"]
    CI --> GCP["GCP folders and network state"]
    AWS --> WA["AWS workload states"]
    Azure --> WZ["Azure workload states"]
    GCP --> WG["GCP workload states"]
```

Cloud foundations are composed from provider-specific modules but delivered through consistent controls. Each cloud retains a separate provider, backend, blast radius, and approval boundary.

## Secure defaults

- AWS private subnets use zonal NAT gateways, VPC DNS is enabled, and flow logs capture all traffic.
- Azure subnets receive dedicated NSGs and the foundation can create a Log Analytics workspace.
- GCP uses custom-mode VPCs, deletes implicit default routes by default, enables Private Google Access and flow logs, and optionally allows SSH only through IAP.
- Organization hierarchy creation is disabled until the operator deliberately supplies management-plane identifiers.

This baseline establishes hierarchy and networking primitives. Identity federation, organization policies, centralized audit logging, security tooling, vending, DNS, private connectivity, backups, and workload modules are separate extension layers.
