variable "cloud_id" {
  type    = string
  default = "b1gpt9ji7bna835e57op"
}
variable "folder_id" {
  type    = string
  default = "b1gcueo7ju4uif0skn7d"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

variable "ip_first" {
  type        = string
  description = "ip-адрес"
  validation {
    condition     = can(cidrhost(var.ip_first, 0))
    error_message = "В каждом октете должна быть цифра не меньше 0 и не больше 255"
  }
}

variable "list_ip" {
  type        = list(string)
  description = "список ip-адресов"
  validation {
    condition     = alltrue([for ip in var.list_ip : can(cidrhost("${ip}", 0))])
    error_message = "В каждом октете должна быть цифра не меньше 0 и не больше 255"
  }
}

variable "string_test" {
  type        = string
  description = "любая строка"
  validation {
    condition     = var.string_test == lower(var.string_test)
    error_message = "Строка содержит символы верхнего регистра"
  }
}

variable "in_the_end_there_can_be_only_one" {
  description = "Who is better Connor or Dunkan?"
  type = object({
    Dunkan = optional(bool)
    Connor = optional(bool)
  })

  default = {
    Dunkan = false
    Connor = true
  }

  validation {
    error_message = "There can be only one MacLeod"
    condition     = (var.in_the_end_there_can_be_only_one.Dunkan == true && var.in_the_end_there_can_be_only_one.Connor == false) || (var.in_the_end_there_can_be_only_one.Dunkan == false && var.in_the_end_there_can_be_only_one.Connor == true)
  }
}