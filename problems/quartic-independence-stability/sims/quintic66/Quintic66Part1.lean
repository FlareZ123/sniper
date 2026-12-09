import Quintic66Base
namespace Quintic66
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem check_13 : check 13 64 (root 13) = true := by decide
#print axioms check_13
theorem check_14 : check 14 64 (root 14) = true := by decide
#print axioms check_14
theorem check_15 : check 15 64 (root 15) = true := by decide
#print axioms check_15
end Quintic66
