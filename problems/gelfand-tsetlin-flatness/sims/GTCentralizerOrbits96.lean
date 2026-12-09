import GTCentralizerBase96
open GTCentralizer96
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem supportFromOrbits : sort (reps.flatMap orbit) = witness := by decide +kernel
#print axioms supportFromOrbits
