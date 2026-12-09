import GTIntertwinerCore96
open GTIntertwiner96
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem closure3 : checkRow 3 = true := by decide +kernel
#print axioms closure3
theorem closure4 : checkRow 4 = true := by decide +kernel
#print axioms closure4
theorem closure5 : checkRow 5 = true := by decide +kernel
#print axioms closure5
