package device.config_test

import data.device.config

test_jtag_enabled {
  input := {"artifact_type":"firmware_image","manifest":{"config":{"jtag_enabled":true}}}
  result := data.device.config.deny with input as input
  count(result) == 1
}

test_debug_disabled {
  input := {"artifact_type":"firmware_image","manifest":{"config":{"jtag_enabled":false,"debug_mode":false}}}
  result := data.device.config.deny with input as input
  count(result) == 0
}
