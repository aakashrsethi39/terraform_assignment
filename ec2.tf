# Two Virtual MAchines
# In default VPC
 #resource "aws_instance" "web1"{
    #ami = "ami-0685bcc683dadb6b9"
    #instance_type = "t3.micro"
    #availability_zone = "ap-south-1a"
    #key_name = "mumbai-key"
    #tags = {
     # Name = "webserver"
    #}
#}

# In customizde VPC
 #resource "aws_instance" "db1"{
  # ami = "ami-0685bcc683dadb6b9"
 #  #instance_type = "t3.micro"
  # availability_zone = "ap-south-1b"
   #key_name = "mumbai-key"
  # subnet_id = aws_subnet.vpc2_subnet1.id #private IP machine
  # associate_public_ip_address = true
  # tags = {
   #   Name = "dbserver"
   #}
 #}