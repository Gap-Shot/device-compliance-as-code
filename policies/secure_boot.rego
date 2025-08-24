package device.secureboot

default deny = []

deny[msg] {
  input.artifact_type == "firmware_image"
  not input.manifest.signed
  msg = "Firmware image is not signed."
}

deny[msg] {
  input.artifact_type == "firmware_image"
  input.manifest.signed == true
  input.manifest.signature_valid == false
  msg = "Firmware signature invalid."
}
