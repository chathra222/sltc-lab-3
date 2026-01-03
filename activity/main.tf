module "web_app" {
  source = "./modules/web_app"

  name_prefix = "chathra"

  instance_type  = "t3.micro"
  instance_count = 2

  vpc_id        = "vpc-00c069f61b4461b22" #Update the VPC id from prerequisites
  public_subnet = false

  alb_listener_arn = "arn:aws:elasticloadbalancing:ap-southeast-1:469795145196:listener/app/shared-alb/fe27c359330b202c/3edc01c73724f4d3" #Update the alb_listener_arn from prerequisites
}
