resource "tls_private_key" "keypair" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
#resource "local_file" "private_key" {
#filename = "./${var.name}.pem"
#file_permission = "600"
#content = tls_private_key.keypair.private_key_pem
#}