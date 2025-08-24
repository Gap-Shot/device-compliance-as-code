package infra.tls

default deny = []

# Expects endpoint.tls_version as "1.0","1.1","1.2","1.3"
deny[msg] {
  input.endpoint
  input.endpoint.tls_version != null
  less_than(input.endpoint.tls_version, "1.2")
  msg = sprintf("Endpoint %s uses TLS %s (min allowed 1.2)", [input.endpoint.name, input.endpoint.tls_version])
}

# helper to compare "1.0","1.1","1.2","1.3" lexicographically
less_than(a, b) {
  # map versions to numeric ordering
  m := {"1.0": 10, "1.1": 11, "1.2": 12, "1.3": 13}
  m[a] < m[b]
}
