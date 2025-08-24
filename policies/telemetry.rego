package device.telemetry

default deny = []

# Ensure manifest declares required telemetry fields
deny[msg] {
  input.artifact_type == "firmware_image"
  not input.manifest.telemetry.boot
  msg = "Boot telemetry not declared in manifest."
}

deny[msg] {
  input.artifact_type == "firmware_image"
  not input.manifest.telemetry.version
  msg = "Version telemetry not declared in manifest."
}
