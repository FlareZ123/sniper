import CorankTwoCore
namespace CorankTwo
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem chunk3_0 : chunk 3 0 4096 = true := by native_decide
theorem chunk3_1 : chunk 3 4096 4096 = true := by native_decide
#print axioms chunk3_0
#print axioms chunk3_1
end CorankTwo
