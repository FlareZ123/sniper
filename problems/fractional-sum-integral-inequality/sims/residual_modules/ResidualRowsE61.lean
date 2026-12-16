import ResidualArithmetic61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidualCertificate61

/- Exact original row statements; +kernel performs reduction in the standard
Lean kernel and avoids the elaborator doing the same reduction first. -/

theorem row_42 : rowCheck 42 517778967 1000000000 = true := by decide +kernel

theorem row_43 : rowCheck 43 6469471 12500000 = true := by decide +kernel

theorem row_44 : rowCheck 44 517344177 1000000000 = true := by decide +kernel

theorem row_45 : rowCheck 45 517138019 1000000000 = true := by decide +kernel

theorem row_46 : rowCheck 46 516938799 1000000000 = true := by decide +kernel

theorem row_47 : rowCheck 47 25837307 50000000 = true := by decide +kernel

theorem row_48 : rowCheck 48 258279847 500000000 = true := by decide +kernel

theorem row_49 : rowCheck 49 516379139 1000000000 = true := by decide +kernel

theorem row_50 : rowCheck 50 516204173 1000000000 = true := by decide +kernel

theorem row_51 : rowCheck 51 258017259 500000000 = true := by decide +kernel

end ResidualCertificate61
