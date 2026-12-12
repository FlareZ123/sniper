import NineBarrier36Core
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36
theorem auto0 : checkAutoAt 0 = true := by decide
theorem auto1 : checkAutoAt 1 = true := by decide
theorem auto2 : checkAutoAt 2 = true := by decide
theorem auto3 : checkAutoAt 3 = true := by decide
#print axioms auto0
#print axioms auto1
#print axioms auto2
#print axioms auto3
end NineBarrier36
