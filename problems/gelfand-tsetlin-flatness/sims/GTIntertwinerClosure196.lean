import GTIntertwinerCore96
open GTIntertwiner96
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem closure0 : checkRow 0 = true := by decide +kernel
#print axioms closure0
theorem closure1 : checkRow 1 = true := by decide +kernel
#print axioms closure1
theorem closure2 : checkRow 2 = true := by decide +kernel
#print axioms closure2
