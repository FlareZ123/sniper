import ResidualArithmetic61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidualCertificate61

/- Exact original row statements; +kernel performs reduction in the standard
Lean kernel and avoids the elaborator doing the same reduction first. -/

theorem row_22 : rowCheck 22 262546307 500000000 = true := by decide +kernel

theorem row_23 : rowCheck 23 8195399 15625000 = true := by decide +kernel

theorem row_24 : rowCheck 24 261978079 500000000 = true := by decide +kernel

theorem row_25 : rowCheck 25 130860167 250000000 = true := by decide +kernel

theorem row_26 : rowCheck 26 522955767 1000000000 = true := by decide +kernel

theorem row_27 : rowCheck 27 522498589 1000000000 = true := by decide +kernel

theorem row_28 : rowCheck 28 8157291 15625000 = true := by decide +kernel

theorem row_29 : rowCheck 29 130414417 250000000 = true := by decide +kernel

theorem row_30 : rowCheck 30 521269777 1000000000 = true := by decide +kernel

theorem row_31 : rowCheck 31 20836049 40000000 = true := by decide +kernel

end ResidualCertificate61
