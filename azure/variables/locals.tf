locals {
  name = "Sanchit"
  role = "cloud admin"
  stringinterpolation = "${local.name}-${local.role}" # string interpolcation is a fancy word for string concatenation
}

output "sinterpol" {
    value = local.stringinterpolation
}

