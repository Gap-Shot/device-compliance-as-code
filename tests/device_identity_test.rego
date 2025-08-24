package device.identity_test

import data.device.identity

test_missing_provisioning {
  input := {"artifact_type": "firmware_image", "manifest": {}}
  result := data.device.identity.deny with input as input
  count(result) == 1
}

test_with_provisioning_ok {
  input := {"artifact_type": "firmware_image", "manifest": {"provisioning": true}}
  result := data.device.identity.deny with input as input
  count(result) == 0
}
