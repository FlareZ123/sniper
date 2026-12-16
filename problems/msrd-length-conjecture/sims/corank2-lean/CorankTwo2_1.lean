import CorankTwoCore
namespace CorankTwo
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem chunk2_2 : chunk 2 8192 4096 = true := by native_decide
theorem chunk2_3 : chunk 2 12288 4096 = true := by native_decide
theorem other2 : checkedOther 2 = true := by native_decide
#print axioms chunk2_2
#print axioms chunk2_3
end CorankTwo
