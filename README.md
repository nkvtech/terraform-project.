# Terraform Project — AWS Network + Bastion Host

 · DevOps · Made by Nikita

## Architecture

VPC 10.0.0.0/16 in il-central-1, spread across 2 Availability Zones:

| Tier    | AZ-a         | AZ-b         | Internet access        |
|---------|--------------|--------------|------------------------|
| Public  | 10.0.1.0/24  | 10.0.2.0/24  | Two-way via IGW        |
| Private | 10.0.11.0/24 | 10.0.12.0/24 | Outbound only via NAT  |
| DB      | 10.0.21.0/24 | 10.0.22.0/24 | None (local only)      |

2 NAT Gateways (one per AZ, each with an Elastic IP) live in the public
subnets. A Bastion host runs in an Auto Scaling Group across both public
subnets, SSH-only Security Group.

## Components

- **AWS_Network/** — VPC, IGW, 6 subnets, 4 route tables, 2 NAT + 2 EIP.
  Publishes vpc_id and subnet ids as outputs.
- **Bastion/** — Security Group (SSH), Launch Template (Amazon Linux 2023,
  t3.micro, custom user_data), Auto Scaling Group (min 1 / max 2).
  Consumes Network outputs via terraform_remote_state.

## Cross-component dependencies

Each component keeps its own state in S3 (same bucket, different keys:
network/terraform.tfstate and bastion/terraform.tfstate). Bastion reads
Network's outputs through a terraform_remote_state data source — no
hardcoded ids, no tight coupling. Network must be applied first.

## How to deploy

Prerequisites: AWS CLI configured (aws configure), Terraform installed,
S3 bucket for state created once manually.

```bash
# 1. Network (must be first)
cd AWS_Network
terraform init
terraform plan
terraform apply

# 2. Bastion (reads Network's remote state)
cd ../Bastion
terraform init
terraform plan
terraform apply
```

Teardown in reverse order: destroy Bastion, then Network.

## Design decisions

- Subnet CIDRs come from list variables + count — no duplication,
  easy to reuse for dev/prod.
- Common tags via merge() on every resource.
- DB route table has no default route — the DB tier is fully isolated.
- One NAT per AZ so each private subnet exits through its own AZ
  (no cross-AZ traffic, survives an AZ failure).
- Credentials are never stored in code — only via aws configure.

## Evidence

Screenshots of terraform apply output and the EC2 console are in
the screenshots/ folder.