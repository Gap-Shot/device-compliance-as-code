package ci.secrets_test

import data.ci.secrets

test_secret_found {
  input := {"scan_results": [{"path":"src/config.py","severity":"HIGH"}]}
  result := data.ci.secrets.deny with input as input
  count(result) == 1
}

test_no_secret {
  input := {"scan_results": []}
  result := data.ci.secrets.deny with input as input
  count(result) == 0
}
