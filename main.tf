provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "web" {
  ami           = "ami-0123456789abcdef0" # placeholder, only for the preview
  instance_type = "t3.large"

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }
  

  tags = {
    Name  = "demo-web"
    Owner = "nithish"
  }
}
