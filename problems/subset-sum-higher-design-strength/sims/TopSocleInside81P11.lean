import TopSocleInside81Core

namespace TopSocleP11

def batch : List (Nat × Nat × Nat × Nat × Nat × Nat) := profiles.filter (fun t => t.1 == 11)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batch_count : batch.length = 166 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem batch_remainder : batch.filter (fun t => !(passes t)) = [] := by decide

#print axioms batch_count
#print axioms batch_remainder

end TopSocleP11
