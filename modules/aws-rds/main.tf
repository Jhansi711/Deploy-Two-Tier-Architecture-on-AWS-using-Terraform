resource "aws_db_subnet_group" "db_subnet_group" {
  name       = var.sg-name
  subnet_ids = [data.aws_subnet.private-subnet1.id, data.aws_subnet.private-subnet2.id]
}

resource "aws_db_instance" "mysql" {
  identifier              = var.rds-name
  engine                  = "mysql"
  instance_class          = "db.t4g.micro"
  allocated_storage       = 20
  db_name                 = var.db-name
  username                = var.rds-username
  password                = var.rds-pwd
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids  = [data.aws_security_group.db-sg.id]
  publicly_accessible     = false
  multi_az                = false
  storage_encrypted       = true
  backup_retention_period = 1
  skip_final_snapshot     = true
}
