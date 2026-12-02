# Create an EC2 instance in AWS
resource "aws_instance" "main" {

  # AMI ID used to launch the EC2 instance
  ami = data.aws_ami.name.id

  # EC2 instance type (e.g., t3.micro)
  # Value is passed through the input variable
  instance_type = var.instance_type

  # Attach the Security Groups passed through the input variable
  vpc_security_group_ids = var.sg_ids

  # Combine EC2-specific tags, common tags, and the Name tag
  tags = merge(
    var.ec2_tags,       # Tags specific to the EC2 instance
    local.common_tags,  # Common tags shared across resources
    {
      # Dynamically generate the EC2 Name tag
      # Example: roboshop-dev-mongodb
      Name = "${var.project}-${var.environment}-${var.component}"
    }
  )
}