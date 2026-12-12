resource "aws_security_group_rule" "bastion_internet" {
    type        = "ingress"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [local.my_ip]
    security_group_id   = local.bastion_sg_id

}

resource "aws_security_group_rule" "mongodb_bastion" {
    type                    = "ingress"
    from_port               = 22
    to_port                 = 22
    protocol                = "tcp"
    source_security_group_id= local.bastion_sg_id
    security_group_id       = local.mongodb_sg_id
}

resource "aws_security_group_rule" "redis_bastion" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  # Where traffic is coming from
  source_security_group_id = local.bastion_sg_id
  security_group_id = local.redis_sg_id
}

# MySQL
resource "aws_security_group_rule" "mysql_bastion" {
  type              = "ingress"
  from_port         = 3306
  to_port           = 3306
  protocol          = "tcp"
  # Where traffic is coming from
  source_security_group_id = local.bastion_sg_id
  security_group_id = local.mysql_sg_id
}

resource "aws_security_group_rule" "mysql_eks_node_group" {
  type              = "ingress"
  from_port         = 3306
  to_port           = 3306
  protocol          = "tcp"
  # Where traffic is coming from
  source_security_group_id = local.eks_node_group_sg_id
  security_group_id = local.mysql_sg_id
}
# RabbitMQ
resource "aws_security_group_rule" "rabbitmq_bastion" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  # Where traffic is coming from
  source_security_group_id = local.bastion_sg_id
  security_group_id = local.rabbitmq_sg_id
}

resource "aws_security_group_rule" "ingress_alb_public" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  # Where traffic is coming fromte
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = local.ingress_alb_sg_id
}

resource "aws_security_group_rule" "eks_control_plane_bastion" {
    type            = "ingress"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    source_security_group_id = local.bastion_sg_id
    security_group_id = local.eks_control_plane_sg_id
}
 
resource "aws_security_group_rule" "eks_node_group_bastion" {
    type            = "ingress"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    source_security_group_id = local.bastion_sg_id
    security_group_id = local.eks_node_group_sg_id
}

resource "aws_security_group_rule" "eks_node_group_eks_control_plane" {
    type            = "ingress"
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    source_security_group_id = local.eks_node_group_sg_id
    security_group_id = local.eks_control_plane_sg_id
}
resource "aws_security_group_rule" "eks_control_plane_eks_node_group" {
    type            = "ingress"
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    source_security_group_id = local.eks_control_plane_sg_id
    security_group_id = local.eks_node_group_sg_id
}

