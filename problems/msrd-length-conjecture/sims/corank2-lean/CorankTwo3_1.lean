import CorankTwoCore
namespace CorankTwo
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem chunk3_2 : chunk 3 8192 4096 = true := by native_decide
theorem chunk3_3 : chunk 3 12288 4096 = true := by native_decide
theorem other3 : checkedOther 3 = true := by native_decide
#print axioms chunk3_2
#print axioms chunk3_3
end CorankTwo
