import ResidualArithmetic61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidualCertificate61

/- Exact original row statements; +kernel performs reduction in the standard
Lean kernel and avoids the elaborator doing the same reduction first. -/

theorem row_12 : rowCheck 12 106918299 200000000 = true := by decide +kernel

theorem row_13 : rowCheck 13 533165709 1000000000 = true := by decide +kernel

theorem row_14 : rowCheck 14 265947291 500000000 = true := by decide +kernel

theorem row_15 : rowCheck 15 106150501 200000000 = true := by decide +kernel

theorem row_16 : rowCheck 16 105943877 200000000 = true := by decide +kernel

theorem row_17 : rowCheck 17 52877921 100000000 = true := by decide +kernel

theorem row_18 : rowCheck 18 527919051 1000000000 = true := by decide +kernel

theorem row_19 : rowCheck 19 65891043 125000000 = true := by decide +kernel

theorem row_20 : rowCheck 20 526398361 1000000000 = true := by decide +kernel

theorem row_21 : rowCheck 21 21028873 40000000 = true := by decide +kernel

end ResidualCertificate61
