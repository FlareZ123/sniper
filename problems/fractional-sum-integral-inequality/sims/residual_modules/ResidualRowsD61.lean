import ResidualArithmetic61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidualCertificate61

/- Exact original row statements; +kernel performs reduction in the standard
Lean kernel and avoids the elaborator doing the same reduction first. -/

theorem row_32 : rowCheck 32 6506881 12500000 = true := by decide +kernel

theorem row_33 : rowCheck 33 520216169 1000000000 = true := by decide +kernel

theorem row_34 : rowCheck 34 259948533 500000000 = true := by decide +kernel

theorem row_35 : rowCheck 35 103918413 200000000 = true := by decide +kernel

theorem row_36 : rowCheck 36 129825043 250000000 = true := by decide +kernel

theorem row_37 : rowCheck 37 129755121 250000000 = true := by decide +kernel

theorem row_38 : rowCheck 38 259376093 500000000 = true := by decide +kernel

theorem row_39 : rowCheck 39 259247267 500000000 = true := by decide +kernel

theorem row_40 : rowCheck 40 518246851 1000000000 = true := by decide +kernel

theorem row_41 : rowCheck 41 518008517 1000000000 = true := by decide +kernel

end ResidualCertificate61
