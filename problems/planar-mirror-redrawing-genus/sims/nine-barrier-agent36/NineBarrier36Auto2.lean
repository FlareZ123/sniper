import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem auto8 : checkAutoAt 8 = true := by decide
theorem auto9 : checkAutoAt 9 = true := by decide
theorem auto10 : checkAutoAt 10 = true := by decide
theorem auto11 : checkAutoAt 11 = true := by decide
theorem groupChecked : checkGroup = true := by decide
#print axioms auto8
#print axioms auto9
#print axioms auto10
#print axioms auto11
#print axioms groupChecked
end NineBarrier36
