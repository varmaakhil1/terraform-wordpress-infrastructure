# WordPress on AWS

Infrastructure design · Reviewed 2026-12-17

An application needs database access without exposing the database to arbitrary clients.

**Stack** · Terraform · EC2 · RDS · VPC

Design exercise only.

[GitHub repository](https://github.com/varmaakhil1/terraform-wordpress-infrastructure)

## Network policy

A security group reference follows the workload as its IP changes. Private subnets isolate MySQL. The host accepts no SSH connections.

![Conceptual diagram · Network policy](diagrams/system.svg)

## Architecture assessment

The following trade-offs are a current engineering assessment. Proposed checks describe future work unless execution is recorded above.

### Requirements

A web host must reach MySQL without opening the database or SSH to arbitrary clients.

### Technology selection

Security group references avoid tracking changing host IPs. A client allowlist is simple for a lab. A managed edge with private compute would better support multiple clients.

### Decision and alternative

One EC2 instance and a single database instance are cheaper to study but expose single points of failure. Two subnets alone do not provide failover.

### Data consistency

Use independent locked state per environment. State rollback does not restore application data. Review resource replacement and snapshot identifiers before any migration.

### Deployment, signals and scaling

Proposed signals include connection exhaustion, disk headroom and failed HTTPS checks. An autoscaling group requires externalised assets and session state. No live load tests were run.

### Security and recovery

Use managed secrets and a separate application identity. Test snapshot restore in isolation and reconcile uploaded files with database records. Provisioning and runtime bootstrap remain outside validation.

### Limits and next steps

No resources provisioned. Application bootstrap and state migration are outside scope.
