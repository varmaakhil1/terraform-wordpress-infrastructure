variable "web_ami" {
  type        = string
  description = "Approved prebuilt hardened WordPress AMI in eu-central-1"
  validation {
    condition     = can(regex("^ami-[a-f0-9]{17}$", var.web_ami))
    error_message = "Supply a regional AMI id."
  }
}
resource "aws_db_subnet_group" "wp" {
  subnet_ids = module.network.private_subnets
}
resource "aws_db_instance" "wp" {
  engine                      = "mysql"
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  db_name                     = "wordpress"
  username                    = "wpadmin"
  manage_master_user_password = true
  storage_encrypted           = true
  publicly_accessible         = false
  db_subnet_group_name        = aws_db_subnet_group.wp.name
  vpc_security_group_ids      = [module.network.database_group]
  backup_retention_period     = 7
  skip_final_snapshot         = false
  final_snapshot_identifier   = "wp-${var.environment}-final"
  deletion_protection         = true
}
resource "aws_instance" "web" {
  ami                         = var.web_ami
  instance_type               = "t3.micro"
  subnet_id                   = module.network.public_subnet
  associate_public_ip_address = true
  vpc_security_group_ids      = [module.network.web_group]
  metadata_options {
    http_tokens = "required"
  }
  root_block_device {
    encrypted = true
  }
}
output "database_address" {
  value     = aws_db_instance.wp.address
  sensitive = true
}
