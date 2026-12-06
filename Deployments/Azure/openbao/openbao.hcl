# OpenBao opera dentro de la red privada de Docker. No se publica el puerto 8200
# en el host. Para un clúster de más de un nodo, sustituir este almacenamiento
# Raft local por una configuración de alta disponibilidad antes de escalar.
ui = true

storage "raft" {
  path    = "/openbao/file"
  node_id = "tcg-community-1"
}

listener "tcp" {
  address         = "0.0.0.0:8200"
  cluster_address = "0.0.0.0:8201"

  tls_disable = false

  tls_cert_file = "/openbao/tls/tls.crt"
  tls_key_file  = "/openbao/tls/tls.key"
}

api_addr     = "http://openbao:8200"
cluster_addr = "https://openbao:8201"
