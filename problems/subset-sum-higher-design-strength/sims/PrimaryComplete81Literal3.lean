import PrimaryComplete81Core
open PrimaryComplete81

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_3 : literalRemainder 3 0 = true := by decide

#print axioms literal_3
