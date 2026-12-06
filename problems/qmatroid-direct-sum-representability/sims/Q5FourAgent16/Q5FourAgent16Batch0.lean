import Q5FourAgent16Data
namespace Q5FourAgent16
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem chunk0 : checkChunk 0 cert0 = true := by decide
theorem chunk1 : checkChunk 32 cert1 = true := by decide
theorem chunk2 : checkChunk 64 cert2 = true := by decide
theorem chunk3 : checkChunk 96 cert3 = true := by decide
theorem chunk4 : checkChunk 128 cert4 = true := by decide
#print axioms chunk0
#print axioms chunk1
#print axioms chunk2
#print axioms chunk3
#print axioms chunk4
end Q5FourAgent16
