import Q5FourAgent16Data
namespace Q5FourAgent16
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem chunk5 : checkChunk 160 cert5 = true := by decide
theorem chunk6 : checkChunk 192 cert6 = true := by decide
theorem chunk7 : checkChunk 224 cert7 = true := by decide
theorem chunk8 : checkChunk 256 cert8 = true := by decide
theorem chunk9 : checkChunk 288 cert9 = true := by decide
#print axioms chunk5
#print axioms chunk6
#print axioms chunk7
#print axioms chunk8
#print axioms chunk9
end Q5FourAgent16
