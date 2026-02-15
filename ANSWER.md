# Домашнее задание к занятию "`Использование Terraform в команде`" - `Кутейкин Станислав`

**ЗДРАВСТВУЙТЕ!**

---

---

## Задание 1

tllint обнаружил только одну ошибку, отсутствие файла с ключом, так как у него нет доступа и он не находится в локальной директории, где шла проверка

![img1.1](./img/img1.1.png)

Checkov сделал 3 успешные проверки, и 10 проверок упали, их типы:
*Ensure security group is assigned to network interface.*  
*Ensure compute instance does not have public IP.*  
*Ensure Terraform module sources use a commit hash*  
*Ensure Terraform module sources use a tag with a version number*  

![img1.2](./img/img1.2.png)

---

## Задание 2

Сделал bucket, подключил его

```hcl
  backend "s3" {
    shared_credentials_files = [ "~/.aws/credentials" ]  
    profile = "default"
    bucket = "tfstate-netology-ksd"
    key     = "terraform.tfstate"
    region = "ru-central1"

    use_lockfile = true
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }
    skip_region_validation = true
    skip_credentials_validation = true
    skip_requesting_account_id = true
    skip_s3_checksum = true
  }
```

В общем сделал все по пунктам, ниже скриншоты действий. единственное, так как у меня инфраструктура была убита, то иницализация прошла без миграции, после apply одного из модулей tfstate был отправлен в бакет

![img2.1](./img/img2.1.png)

![img2.2](./img/img2.2.png)

![img2.3](./img/img2.3.png)

![img2.4](./img/img2.4.png)

![img2.5](./img/img2.5.png)

---

## Задание 3

Проверка кода показала только одну утечку секрета, но так было сказано сделать в задании. в остальном на код не ругался ни tflint ни checkov

![img3.1](./img/img3.1.png)

![img3.2](./img/img3.2.png)

ссылка на PR [https://github.com/Stanislav-14/lesson_4_deep_methods_terraform/pull/1]

---

## Задание 4

переменная с валидацией на первое подзадание

```hcl
variable "ip_first" {
  type        = string
  description = "ip-адрес"
  validation {
    condition     = can(cidrhost(var.ip_first, 0))
    error_message = "В каждом октете должна быть цифра не меньше 0 и не больше 255"
  }
}
```

Переменная на второе подзадание

```hcl
variable "list_ip" {
  type        = list(string)
  description = "список ip-адресов"
  validation {
    condition     = alltrue([for ip in var.list_ip : can(cidrhost("${ip}", 0))])
    error_message = "В каждом октете должна быть цифра не меньше 0 и не больше 255"
  }
}
```

Скриншоты выполнения

![img4.1](./img/img4.1.png)

![img4.2](./img/img4.2.png)

![img4.3](./img/img4.3.png)

![img4.4](./img/img4.4.png)

---

## Задание 5

Переменная для первого подзадания

```hcl
variable "string_test" {
  type        = string
  description = "любая строка"
  validation {
    condition     = var.string_test == lower(var.string_test)
    error_message = "Строка содержит символы верхнего регистра"
  }
}
```

Для второго подзадания

```hcl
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
```

Скриншоты с выполнением

![img5.1](./img/img5.1.png)

![img5.2](./img/img5.2.png)

---

## Задание 6

Задание сделаю после изучения CI/CD

---

## Задание 7

Пошел как обычно по усложняющему пути, отдельный root модуль, который вызывает модуль создания s3_bucket. Скриншоты не делал. root модуль лежит в поддиректории *task_7_s3_bucket*, а отдельный модуль в папке modules. Вроде все пункты учел. По примеру настройки и переменным outputs можно спокойно подключить минимальный s3_bucket

---

**СПАСИБО ЗА ПРОВЕРКУ!**
