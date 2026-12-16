import GTCentralizerBase96
open GTCentralizer96
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem comm4 : check 4 = true := by decide +kernel
#print axioms comm4
