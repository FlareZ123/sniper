import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s3_5 : Schedule (3*5) := [
  partner [(0,2),(1,13),(3,6),(4,5),(7,8),(9,10),(12,14)],
  partner [(0,1),(2,5),(4,7),(6,8),(9,12),(10,11),(13,14)],
  partner [(0,2),(1,13),(3,4),(5,8),(6,9),(7,10),(11,14)],
  partner [(0,3),(1,4),(2,5),(6,7),(8,11),(10,13),(12,14)],
  partner [(0,12),(1,13),(2,14),(3,6),(4,7),(5,8),(9,10)]
]

theorem s3_5_valid : Valid (torusEdge 3 5) s3_5 := valid_of_check (by decide)
theorem s3_5_complete : Complete s3_5 := complete_of_check (by decide)
theorem s3_5_exact : Exact 3 5 5 := by
  apply exact_of_witness (t:=5) s3_5_valid s3_5_complete rfl
  intro s hv hc
  exact odd_torus_lower 1 2 (by decide) (by decide) hv hc
#print axioms s3_5_exact

end Gossip42
