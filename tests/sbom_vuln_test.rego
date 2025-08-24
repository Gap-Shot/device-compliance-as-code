package ci.sbom_test

import data.ci.sbom

test_critical_cve_blocks {
  input := {"sbom":{"packages":[{"name":"libx","cve":"CVE-1","cvss_score":9.1,"exception":false}]}}
  result := data.ci.sbom.deny with input as input
  count(result) == 1
}

test_non_critical_ok {
  input := {"sbom":{"packages":[{"name":"libx","cve":"CVE-2","cvss_score":5.0,"exception":false}]}}
  result := data.ci.sbom.deny with input as input
  count(result) == 0
}
