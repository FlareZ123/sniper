import Quintic66Base
namespace Quintic66
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem check_16 : check 16 64 (root 16) = true := by decide
#print axioms check_16
theorem check_17 : check 17 64 (root 17) = true := by decide
#print axioms check_17
theorem check_18 : check 18 64 (root 18) = true := by decide
#print axioms check_18
theorem check_19 : check 19 64 (root 19) = true := by decide
#print axioms check_19
end Quintic66
