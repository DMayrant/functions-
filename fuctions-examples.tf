locals {
  name = "John Doe"
  age  = 30
  my_object = {
    key1 = 10
    key2 = "my_value"
  }
}

output "example1" {
  value = upper(local.name) #upper, lower or startswith 
}

output "example2" {
  value = pow(local.age, 2)
}

output "example3" {
  value = file("${path.module}/users.YAML")
  # yamldecode(file("${path.module}/users.YAML")).users to decode a yaml file 
} # jsondecode(file("${path.module}/users.JSON")) have a JSON file first

output "example4" {
  value = yamlencode(local.my_object) # yamlencode = encode to YAML
}                                     # jsonencode = encode to JSON 
