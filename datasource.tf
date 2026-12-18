# --------------------------------------------------------
# Get Latest Red Hat 9 AMI
# --------------------------------------------------------
data "aws_ami" "name" {
  most_recent = true
  owners      = ["973714476881"]

  # Filter AMI by name
  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  # Filter AMI by virtualization type
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# --------------------------------------------------------
# Display AMI ID
# --------------------------------------------------------
output "ami_id" {
  value = data.aws_ami.name.id
}