
resource "aws_instance" "openvpn" {
  ami                    = data.aws_ami.openvpn.id
  instance_type          = "t3.micro"
  key_name = aws_key_pair.openvpnas.key_name
  vpc_security_group_ids = [data.aws_ssm_parameter.vpn_sg_id.value]
  subnet_id              = local.public_subnet_id
  user_data = file("user-data.sh")

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project_name}-${var.environment}-vpn" # expense-dev-vpn
    }
  )
}


resource "aws_key_pair" "openvpnas" {
  key_name   = "openvpnas"
  public_key = file("C:\\devops\\daws-82s\\openvpnas.pub")
}

output "vpn_pub_ip" {
  value = aws_instance.openvpn.public_ip
}