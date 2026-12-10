import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s3_9 : Schedule (3*9) := [
  partner [(1,2),(3,4),(5,8),(6,7),(9,10),(11,14),(12,13),(15,16),(17,20),(18,19),(21,22),(23,26),(24,25)],
  partner [(0,1),(4,5),(6,9),(8,11),(12,15),(13,14),(16,17),(18,20),(19,22),(21,24),(25,26)],
  partner [(0,24),(1,4),(2,26),(3,6),(5,8),(7,10),(9,11),(12,14),(13,16),(15,18),(17,20),(21,23),(22,25)],
  partner [(0,3),(1,25),(2,5),(4,7),(6,9),(8,11),(10,13),(12,15),(14,17),(16,19),(18,21),(20,23),(24,26)],
  partner [(0,2),(1,4),(3,6),(5,8),(7,10),(9,12),(11,14),(13,16),(15,18),(17,20),(21,24),(22,25),(23,26)],
  partner [(0,24),(1,25),(2,26),(3,5),(4,7),(6,9),(8,11),(10,13),(12,15),(14,17),(18,21),(19,22),(20,23)],
  partner [(0,2),(1,4),(3,6),(5,8),(9,12),(10,11),(13,14),(15,18),(16,19),(17,20),(21,24),(22,25),(23,26)]
]

theorem s3_9_valid : Valid (torusEdge 3 9) s3_9 := valid_of_check (by decide)
theorem s3_9_complete : Complete s3_9 := complete_of_check (by decide)
theorem s3_9_exact : Exact 3 9 7 := by
  apply exact_of_witness (t:=7) s3_9_valid s3_9_complete rfl
  intro s hv hc
  exact odd_torus_lower 1 4 (by decide) (by decide) hv hc
#print axioms s3_9_exact

end Gossip42
