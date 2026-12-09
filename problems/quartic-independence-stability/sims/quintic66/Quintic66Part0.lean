import Quintic66Base
namespace Quintic66
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem check_5 : check 5 64 (root 5) = true := by decide
#print axioms check_5
theorem check_6 : check 6 64 (root 6) = true := by decide
#print axioms check_6
theorem check_7 : check 7 64 (root 7) = true := by decide
#print axioms check_7
theorem check_8 : check 8 64 (root 8) = true := by decide
#print axioms check_8
theorem check_9 : check 9 64 (root 9) = true := by decide
#print axioms check_9
theorem check_10 : check 10 64 (root 10) = true := by decide
#print axioms check_10
theorem check_11 : check 11 64 (root 11) = true := by decide
#print axioms check_11
theorem check_12 : check 12 64 (root 12) = true := by decide
#print axioms check_12
end Quintic66
