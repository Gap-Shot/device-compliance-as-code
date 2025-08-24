package device.config

default deny = []

deny[msg] {
  input.artifact_type == "firmware_image"
  input.manifest.config.jtag_enabled == true
  msg = "Production build enables JTAG - insecure for production."
}

deny[msg] {
  input.artifact_type == "firmware_image"
  input.manifest.config.debug_mode == true
  msg = "Production build enables debug_mode - insecure for production."
}
