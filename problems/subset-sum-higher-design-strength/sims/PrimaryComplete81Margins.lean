import PrimaryComplete81Core
open PrimaryComplete81

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem proper_count : outProfiles.length = 366 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem proper_remainder : outProfiles.filter (fun t => !(properPass t)) =
  [(3,9,2,2,2,1),(3,9,2,2,2,2)] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank2_count : rank2Profiles.length = 289 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank2_remainder : rank2Profiles.filter (fun t => !(rank2Pass t)) =
  [(3,9,2,2,2,1),(3,9,2,2,2,2),(3,9,2,2,3,0)] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem inside_count : insideSmall.length = 178 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem inside_remainder : insideSmall.filter (fun t => !(insidePass t)) =
  [(1,3,2,1),(1,3,2,2),(2,3,3,0),(2,3,3,1)] := by decide

#print axioms proper_count
#print axioms proper_remainder
#print axioms rank2_count
#print axioms rank2_remainder
#print axioms inside_count
#print axioms inside_remainder
