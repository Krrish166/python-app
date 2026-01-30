resource "aws_alb" "frontend_alb" {
  name = "frontend-alb"
  load_balancer_type = "application"
  internal = false
  subnets = [aws_subnet.pub-sub-1.id,aws_subnet.pub-sub-2.id]
  security_groups = [aws_security_group.alb_external_sg.id]
  depends_on = [ aws_lb_target_group.frontend_tg ]
  
}

resource "aws_lb_target_group" "frontend_tg" {
  name     = "frontend-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.my-vpc.id
  target_type = "instance"
  depends_on = [ aws_vpc.my-vpc ]

  health_check {
    path                = "/"
    port                = "80"
    protocol            = "HTTP"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "frontend-tg"
  }
}

resource "aws_lb_target_group_attachment" "frontend_attach" {
  target_group_arn = aws_lb_target_group.frontend_tg.arn
  target_id = aws_instance.frontend.id
  port = 80
}


resource "aws_lb_listener" "external_http" {
  load_balancer_arn = aws_alb.frontend_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.frontend_tg.arn
  }
  depends_on = [aws_lb_target_group.frontend_tg]
}

