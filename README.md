![Infrastructure cover](assets/cover.svg)

# WordPress on AWS · infrastructure reference

A lab network across two availability zones. Two edge subnets use the internet gateway. Two private subnets have no internet route. SSH has no ingress rule. The database accepts TCP 3306 only from the web security group. No inbound traffic by default. An optional single IPv4 /32 enables HTTPS. A read-only S3 policy example is generated but never attached.

Use Terraform 1.10+ and provider registry access. From this directory run:

```sh
terraform fmt -check -recursive
terraform init -backend=false -input=false
terraform validate
```

See example.tfvars.example. Keep lab and test in separate accounts or working directories with separate state keys and grants. The S3 backend example requires a pre-existing, private, versioned bucket with encryption and locking. Never commit state. No AWS credentials are needed for validation. No resources are created by these checks.

Validation leaves only local provider cache and lock metadata. Keep the provider lock file. For any separately authorised deployment, confirm account and state, preserve backups, review a destroy plan and obtain approval before cleanup. Never reuse existing PROJECT state.

## Migration boundary

Proposed fresh replacement for PROJECT. Applying over legacy addresses can destroy resources. No remote rename, state migration or bootstrap is included. Supply a prebuilt AMI with TLS and a reviewed, separate runtime secret delivery path. RDS manages the master secret. Provision a restricted WordPress database user separately. Egress is limited to MySQL so updates and secret delivery require additional reviewed connectivity. This is not a running WordPress installer.

Budget for one t3.micro EC2 instance, public IPv4, EBS, a single db.t3.micro MySQL instance with 20 GiB, snapshots, Secrets Manager and transfer. Charges can accrue. Before authorised cleanup, plan a unique final snapshot and separately approve changing deletion protection. Retained snapshots incur costs.


[Engineering assessment](CASE-STUDY.md)
