import CorankTwoCore
namespace CorankTwo
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem chunk2_0 : chunk 2 0 4096 = true := by native_decide
theorem chunk2_1 : chunk 2 4096 4096 = true := by native_decide
#print axioms chunk2_0
#print axioms chunk2_1
end CorankTwo
