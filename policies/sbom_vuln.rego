package ci.sbom

default deny = []

# Fail build on any package with cvss >= 9.0 unless exception flag true
deny[msg] {
  some i
  p := input.sbom.packages[i]
  p.cvss_score >= 9.0
  not p.exception
  msg = sprintf("Critical CVE %s in package %s (cvss=%.1f)", [p.cve, p.name, p.cvss_score])
}
