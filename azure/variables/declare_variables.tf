#````````````````````````````````````  declare a variable of type string

variable "string-var" {
  type = string
  description = "resource name"
  default = "someDefaultName"
}

output "var-name" {
  value = var.string-var
}


# ``````````````````````````````````` declare a variable of type boolean

variable "typebool" {
  type = bool
  description = "this is how to declare a variable of type boolean"
  default = false # boolean variables only take true or false as values
}

output "bool-var" {
  value = var.typebool
}

#````````````````````````````````````` declare a variable of type list

variable "list-var" {
  type = map()
}