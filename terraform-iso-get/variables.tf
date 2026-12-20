# Terraform variables for kubernetes.

# Secret variables
variable "pve_host"{
  type      = string
  sensitive = true
}

variable "pve_api_token" {
  type      = string
  sensitive = true
}

variable "pve_ssh_user" {
  type      = string
  sensitive = true
}

variable "pve_ssh_pass" {
  type      = string
  sensitive = true
}

variable "sshuser" {
  type      = string
  sensitive = true
}

variable "sshpass" {
  type      = string
  sensitive = true
}

variable "sshkey" {
  type      = list(string)
  sensitive = true
}

# common variables used on all pulls
variable "common" {
  default = {
    type            = "iso"
    datastore       = "nomad"
    node            = "pve1"
    overwrite       = true
    overwrite-unmgd = true
  }
}
# Alma Linux
variable "alma" {
  default = {
    url           = "https://repo.almalinux.org/almalinux/10/isos/x86_64/AlmaLinux-10.3-x86_64-minimal.iso"
    filename      = "alma.iso"
  }
}

# Alpine Linux
variable "alpine" {
  default = {
    url           = "https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/x86_64/alpine-virt-3.24.4-x86_64.iso"
    filename      = "alpine.iso"
  }
}

# Arch Linux
variable "arch" {
  default = {
    url           = "https://fastly.mirror.pkgbuild.com/iso/2026.11.01/archlinux-x86_64.iso"
    filename      = "arch.iso"
  }
}

# CentOS Streams
variable "centos" {
  default = {
    url           = "https://mirror.stream.centos.org/10-stream/BaseOS/x86_64/iso/CentOS-Stream-10-latest-x86_64-boot.iso"
    filename      = "centos.iso"
  }
}

# Debian Linux
variable "debian" {
  default = {
    url           = "https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/debian-13.8.0-amd64-netinst.iso"
    filename      = "debian.iso"
  }
}

# Fedora Server
variable "fedora" {
  default = {
    url           = "https://download.fedoraproject.org/pub/fedora/linux/releases/45/Server/x86_64/iso/Fedora-Server-netinst-x86_64-45-1.4.iso"
    filename      = "fedora.iso"
  }
}

# Kali Linux
variable "kali" {
  default = {
    url           = "https://cdimage.kali.org/kali-2026.3/kali-linux-2026.3-installer-netinst-amd64.iso"
    filename      = "kali.iso"
  }
}

# Mint Linux
variable "mint" {
  default = {
    url           = "https://pub.linuxmint.io/stable/22.3/linuxmint-22.3-cinnamon-64bit.iso"
    filename      = "mint.iso"
  }
}

# Rocky Linux
variable "rocky" {
  default = {
    url           = "https://download.rockylinux.org/pub/rocky/10/isos/x86_64/Rocky-10.3-x86_64-boot.iso"
    filename      = "rocky.iso"
  }
}

# Talos Linux
#customization:
#    extraKernelArgs:
#        - console=ttyS0
#        - net.ifnames=0
#        - ipv6.disable=1
#    systemExtensions:
#        officialExtensions:
#            - siderolabs/qemu-guest-agent
#    bootloader: sd-boot
variable "talos" {
  default = {
    url           = "https://factory.talos.dev/image/8bf5465f27dc26e6e532cf04cf8cf7bd165479419eadbb9089bc7f99d9deaee9/v1.14.7/nocloud-amd64.iso"
    filename      = "talos.iso"
  }
}

# Ubuntu Server
variable "ubuntu" {
  default = {
    url           = "https://releases.ubuntu.com/26.04/ubuntu-26.04.1-live-server-amd64.iso"
    filename      = "ubuntu.iso"
  }
}

# Void Linux
variable "void" {
  default = {
    url           = "https://repo-default.voidlinux.org/live/current/void-live-x86_64-20250202-base.iso"
    filename      = "void-glibc.iso"
  }
}
