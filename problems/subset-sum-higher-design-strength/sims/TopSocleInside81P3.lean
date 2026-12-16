import TopSocleInside81Core

namespace TopSocleP3

def batch : List (Nat × Nat × Nat × Nat × Nat × Nat) := profiles.filter (fun t => t.1 == 3)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batch_count : batch.length = 510 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batch_remainder : batch.filter (fun t => !(passes t)) = [(3,9,2,2,3,1),(3,9,2,2,3,2),(3,9,2,2,4,0)] := by decide

#print axioms batch_count
#print axioms batch_remainder

end TopSocleP3
