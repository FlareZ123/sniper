import Q5FourAgent16Data
namespace Q5FourAgent16
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem chunk10 : checkChunk 320 cert10 = true := by decide
theorem chunk11 : checkChunk 352 cert11 = true := by decide
theorem chunk12 : checkChunk 384 cert12 = true := by decide
theorem chunk13 : checkChunk 416 cert13 = true := by decide
theorem chunk14 : checkChunk 448 cert14 = true := by decide
#print axioms chunk10
#print axioms chunk11
#print axioms chunk12
#print axioms chunk13
#print axioms chunk14
end Q5FourAgent16
