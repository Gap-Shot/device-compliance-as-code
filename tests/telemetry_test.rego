package device.telemetry_test

import data.device.telemetry

test_missing_telemetry {
  input := {"artifact_type":"firmware_image","manifest":{}}
  result := data.device.telemetry.deny with input as input
  count(result) >= 1
}

test_has_telemetry {
  input := {"artifact_type":"firmware_image","manifest":{"telemetry":{"boot":true,"version":true}}}
  result := data.device.telemetry.deny with input as input
  count(result) == 0
}
