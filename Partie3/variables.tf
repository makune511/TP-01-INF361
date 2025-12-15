variable "host" { type = string }
variable "user" { type = string }
variable "private_key_path" { type = string }
variable "remote_dir" {
  type = string
  default = "/tmp/tp_create_users"
}
