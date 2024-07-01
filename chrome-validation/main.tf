provider "local" {
  # This provider is used to run local-exec provisioners
}

resource "null_resource" "check_and_install_chrome" {
  provisioner "local-exec" {
    command = "powershell.exe -ExecutionPolicy Bypass -File install_chrome.ps1"
  }
}
