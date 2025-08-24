package device.identity

# Deny publishing firmware that does not declare device identity provisioning
default deny = []

deny[msg] {
  input.artifact_type == "firmware_image"
  not input.manifest.provisioning
  msg = "Firmware image missing provisioning manifest (device certificate/attestation)."
}
