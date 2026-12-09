import Q5FourAgent16Data
namespace Q5FourAgent16
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem chunk15 : checkChunk 480 cert15 = true := by decide
theorem chunk16 : checkChunk 512 cert16 = true := by decide
theorem chunk17 : checkChunk 544 cert17 = true := by decide
theorem chunk18 : checkChunk 576 cert18 = true := by decide
theorem chunk19 : checkChunk 608 cert19 = true := by decide
#print axioms chunk15
#print axioms chunk16
#print axioms chunk17
#print axioms chunk18
#print axioms chunk19
end Q5FourAgent16
