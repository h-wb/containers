target "docker-metadata-action" {}

variable "APP" {
  default = "code-server-ssh"
}

variable "VERSION" {
  # renovate: datasource=docker depName=ghcr.io/coder/code-server
  default = "4.151.0"
}

variable "SOURCE" {
  default = "https://github.com/coder/code-server"
}

group "default" {
  targets = ["image-local"]
}

target "image" {
  inherits = ["docker-metadata-action"]
  args = {
    VERSION = "${VERSION}"
  }
  labels = {
    "org.opencontainers.image.source" = "https://github.com/h-wb/containers"
  }
}

target "image-local" {
  inherits = ["image"]
  output = ["type=docker"]
  tags = ["${APP}:${VERSION}"]
}

target "image-all" {
  inherits = ["image"]
  platforms = ["linux/amd64"]
}
