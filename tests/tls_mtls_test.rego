package infra.tls_test

import data.infra.tls

test_tls_old {
  input := {"endpoint": {"name": "api", "tls_version": "1.0"}}
  result := data.infra.tls.deny with input as input
  count(result) == 1
}

test_tls_ok {
  input := {"endpoint": {"name": "api", "tls_version": "1.2"}}
  result := data.infra.tls.deny with input as input
  count(result) == 0
}
