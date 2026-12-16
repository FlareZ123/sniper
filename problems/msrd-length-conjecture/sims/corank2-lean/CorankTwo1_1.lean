import CorankTwoCore
namespace CorankTwo
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem chunk1_2 : chunk 1 8192 4096 = true := by native_decide
theorem chunk1_3 : chunk 1 12288 4096 = true := by native_decide
theorem other1 : checkedOther 1 = true := by native_decide
#print axioms chunk1_2
#print axioms chunk1_3
end CorankTwo
