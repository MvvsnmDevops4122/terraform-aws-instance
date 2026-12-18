# --------------------------------------------------------
# Create EC2 Instance
# --------------------------------------------------------
resource "aws_instance" "main" {

  # AMI ID used to launch the EC2 instance
  ami = data.aws_ami.name.id

  # EC2 instance type (e.g., t3.micro)
  instance_type = var.instance_type

  # Attach Security Groups to the EC2 instance
  vpc_security_group_ids = var.sg_ids

  # Merge EC2-specific, common, and Name tags
  tags = merge(
    var.ec2_tags,
    local.common_tags,
    {
      # Generate EC2 Name dynamically
      # Example: roboshop-dev-mongodb
      Name = "${var.project}-${var.environment}-${var.component}"
    }
  )
}