package device.secureboot_test

import data.device.secureboot

test_unsigned_firmware {
  input := {"artifact_type": "firmware_image", "manifest": {"signed": false}}
  result := data.device.secureboot.deny with input as input
  count(result) == 1
}

test_signed_valid {
  input := {"artifact_type": "firmware_image", "manifest": {"signed": true, "signature_valid": true}}
  result := data.device.secureboot.deny with input as input
  count(result) == 0
}
