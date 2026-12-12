import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem auto4 : checkAutoAt 4 = true := by decide
theorem auto5 : checkAutoAt 5 = true := by decide
theorem auto6 : checkAutoAt 6 = true := by decide
theorem auto7 : checkAutoAt 7 = true := by decide
#print axioms auto4
#print axioms auto5
#print axioms auto6
#print axioms auto7
end NineBarrier36
