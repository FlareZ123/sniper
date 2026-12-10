import PrimaryComplete81Core
open PrimaryComplete81

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_1 : literalRemainder 1 0 = true := by decide

#print axioms literal_1
