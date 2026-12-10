import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s3_7 : Schedule (3*7) := [
  partner [(0,2),(1,4),(3,5),(6,8),(7,10),(9,12),(11,14),(13,16),(17,20),(18,19)],
  partner [(0,18),(1,19),(2,20),(3,6),(4,7),(5,8),(9,11),(10,13),(12,14),(15,17)],
  partner [(0,3),(1,4),(2,5),(6,9),(7,10),(8,11),(12,13),(14,17),(15,18),(16,19)],
  partner [(0,1),(3,6),(4,7),(5,8),(9,10),(11,14),(12,15),(13,16),(17,20),(18,19)],
  partner [(0,18),(1,19),(2,20),(4,5),(6,7),(8,11),(9,12),(10,13),(14,17),(15,16)],
  partner [(0,3),(1,4),(2,5),(6,9),(7,8),(10,11),(13,14),(15,17),(16,19),(18,20)]
]

theorem s3_7_valid : Valid (torusEdge 3 7) s3_7 := valid_of_check (by decide)
theorem s3_7_complete : Complete s3_7 := complete_of_check (by decide)
theorem s3_7_exact : Exact 3 7 6 := by
  apply exact_of_witness (t:=6) s3_7_valid s3_7_complete rfl
  intro s hv hc
  exact odd_torus_lower 1 3 (by decide) (by decide) hv hc
#print axioms s3_7_exact

end Gossip42
