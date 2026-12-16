import ResidualArithmetic61

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidualCertificate61

/- Exact original row statements; +kernel performs reduction in the standard
Lean kernel and avoids the elaborator doing the same reduction first. -/

theorem row_2 : rowCheck 2 23184977 40000000 = true := by decide +kernel

theorem row_3 : rowCheck 3 35510409 62500000 = true := by decide +kernel

theorem row_4 : rowCheck 4 559997293 1000000000 = true := by decide +kernel

theorem row_5 : rowCheck 5 276993657 500000000 = true := by decide +kernel

theorem row_6 : rowCheck 6 274685837 500000000 = true := by decide +kernel

theorem row_7 : rowCheck 7 272850051 500000000 = true := by decide +kernel

theorem row_8 : rowCheck 8 271348729 500000000 = true := by decide +kernel

theorem row_9 : rowCheck 9 270093557 500000000 = true := by decide +kernel

theorem row_10 : rowCheck 10 269025269 500000000 = true := by decide +kernel

theorem row_11 : rowCheck 11 536205137 1000000000 = true := by decide +kernel

end ResidualCertificate61
