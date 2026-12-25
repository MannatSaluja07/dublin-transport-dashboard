# Who is allowed to WEAR this role? Only EC2 servers.
data "aws_iam_policy_document" "ec2_assume" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

# The role (the badge)
resource "aws_iam_role" "app" {
  name               = "dtd-app-role"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume.json
}

# Permission: let us log in with Session Manager instead of SSH keys
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.app.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# The "badge holder" that attaches the role to an EC2 server
resource "aws_iam_instance_profile" "app" {
  name = "dtd-app-profile"
  role = aws_iam_role.app.name
}
