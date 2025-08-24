package ci.secrets

default deny = []

# Expect input.scan_results to be array of findings with severity fields
deny[msg] {
  some i
  input.scan_results[i].severity == "HIGH"
  msg = sprintf("High severity secret found in %s", [input.scan_results[i].path])
}
