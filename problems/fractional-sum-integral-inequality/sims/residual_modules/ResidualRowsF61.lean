import ResidualArithmetic61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidualCertificate61

/- Exact original row statements; +kernel performs reduction in the standard
Lean kernel and avoids the elaborator doing the same reduction first. -/

theorem row_52 : rowCheck 52 515869913 1000000000 = true := by decide +kernel

theorem row_53 : rowCheck 53 128927529 250000000 = true := by decide +kernel

theorem row_54 : rowCheck 54 515554899 1000000000 = true := by decide +kernel

theorem row_55 : rowCheck 55 10308081 20000000 = true := by decide +kernel

theorem row_56 : rowCheck 56 51525737 100000000 = true := by decide +kernel

theorem row_57 : rowCheck 57 257557337 500000000 = true := by decide +kernel

theorem row_58 : rowCheck 58 102995157 200000000 = true := by decide +kernel

theorem row_59 : rowCheck 59 514840539 1000000000 = true := by decide +kernel

end ResidualCertificate61
