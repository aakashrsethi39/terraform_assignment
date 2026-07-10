# VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "my-vpc"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
}

# Public Subnet
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

resource "aws_s3_bucket" "s3_buck" {
  bucket = "aakashsethi-terraform-state-2026"

}

resource aws_dynamodb_table table {
  name = "backend_table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"

  }

  tags = {

    Name = "backend_table"
  }

}



#resource "aws_subnet" "public2" {
  #vpc_id                  = aws_vpc.main.id
  #cidr_block              = "10.0.2.0/24"
  #availability_zone       = "ap-south-1b"
  #map_public_ip_on_launch = true

  #tags = {
    #Name = "public-subnet-2"
  #}
#}

# Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
}

# Route Table Association
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public_rt.id
}

# Security Group
resource "aws_security_group" "web_sg" {
  name   = "web-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "web" {
  ami                    = "ami-0685bcc683dadb6b9"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = var.key_name

  tags = {
    Name = "terraform-ec2"
  }
}

# DB Subnet Group
#resource "aws_db_subnet_group" "db_subnet" {
  #name       = "db-subnet-group"
  #subnet_ids = [aws_subnet.public.id, aws_subnet.public2.id]
  #tags = {
    #Name = "db-subnet-group"
  #}
#}

# RDS Security Group

#resource "aws_security_group" "rds_sg" {
 # name   = "rds-sg"
  #vpc_id = aws_vpc.main.id

#  ingress {
 #   from_port       = 3306
 #   to_port         = 3306
  #  protocol        = "tcp"
   # security_groups = [aws_security_group.web_sg.id]
  #}

  #egress {
  #  from_port   = 0
   # to_port     = 0
   # protocol    = "-1"
   # cidr_blocks = ["0.0.0.0/0"]
  #}
#}

# RDS MySQL
#resource "aws_db_instance" "mysql" {
 # identifier             = "terraform-mysql"
 # allocated_storage      = 20
 # storage_type           = "gp2"

 # engine                 = "mysql"
  #engine_version         = "8.0"

#  instance_class         = "db.t3.micro"

 # db_name                = "mydb"
  #username               = var.db_username
  #password               = var.db_password

  #skip_final_snapshot    = true

  #db_subnet_group_name   = aws_db_subnet_group.db_subnet.name
  #vpc_security_group_ids = [aws_security_group.rds_sg.id]

  #publicly_accessible    = false
#}