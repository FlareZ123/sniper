import Std

namespace TernaryCurvature8

-- Cross-multiplied rational arithmetic in the analytic endpoint/tail estimates.
theorem endpoint_constant : 349569 < 384400 := by decide
theorem endpoint_log_coefficient : 10593 * 4 < 9 * 4805 := by decide
theorem endpoint_gap : 709 * 64 < 49 * 960 := by decide
theorem tail_exponential : 38 * 15 < 643 := by decide

#print axioms endpoint_constant
#print axioms endpoint_log_coefficient
#print axioms endpoint_gap
#print axioms tail_exponential

end TernaryCurvature8
