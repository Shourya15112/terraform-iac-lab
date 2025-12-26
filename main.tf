module "ec2_server" {
  source        = "./modules/ec2"
  instance_type = var.instance_type
  project_name  = var.project_name
  ssm_role      = aws_iam_role.ssm_role.name
}

resource "aws_iam_role" "ssm_role" {
  name = "tf-ssm-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = { Service = "ec2.amazonaws.com" },
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm_attach" {
  role       = aws_iam_role.ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
