# Application Load Balancer using your existing security group
resource "aws_lb" "opf_alb" {
  name               = "opf-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.opf_security_group.id]
  subnets            = [
    aws_subnet.opf_subnet_us_east_1a.id,
    aws_subnet.opf_subnet_us_east_1b.id
  ]

  tags = {
    Name = "opf_alb"
  }
}

# Target Group for EC2 instances
resource "aws_lb_target_group" "opf_tg" {
  name     = "opf-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.opf_vpc.id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

# Attach Instance 1 and Instance 2 to the Target Group
resource "aws_lb_target_group_attachment" "opf_ec2_1a_attach" {
  target_group_arn = aws_lb_target_group.opf_tg.arn
  target_id        = aws_instance.opf_instance.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "opf_ec2_1b_attach" {
  target_group_arn = aws_lb_target_group.opf_tg.arn
  target_id        = aws_instance.opf_instance2.id
  port             = 80
}

# Forward port 80 traffic from ALB to Target Group
resource "aws_lb_listener" "opf_http_listener" {
  load_balancer_arn = aws_lb.opf_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.opf_tg.arn
  }
}

# Print the ALB URL after apply
output "alb_dns_name" {
  value = "http://${aws_lb.opf_alb.dns_name}"
}
