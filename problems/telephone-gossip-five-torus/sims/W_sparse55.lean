import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def sparse55 : Schedule (5*5) := [
  partner [(1,2),(3,4),(5,10),(6,11),(7,12),(8,13),(9,14),(15,16),(17,22),(18,19),(20,21),(23,24)],
  partner [(0,1),(2,22),(3,23),(4,9),(5,6),(7,8),(10,11),(12,17),(13,14),(15,20),(19,24)],
  partner [(0,4),(1,2),(3,8),(6,7),(10,15),(14,19),(16,21),(17,18),(20,24),(22,23)],
  partner [(0,20),(1,6),(2,7),(3,23),(4,24),(5,9),(10,14),(12,13),(15,19),(16,17)],
  partner [(0,1),(2,22),(4,9),(5,6),(7,8),(10,11),(12,17),(13,14),(15,16),(19,24),(20,21)],
  partner [(1,2),(3,4),(5,10),(6,11),(7,12),(8,13),(9,14),(15,20),(16,21),(17,22),(18,19),(23,24)]
]

theorem sparse55_valid : Valid (torusEdge 5 5) sparse55 := valid_of_check (by decide)
theorem sparse55_complete : Complete sparse55 := complete_of_check (by decide)
theorem sparse55_exact : Exact 5 5 6 := by
  apply exact_of_witness (t:=6) sparse55_valid sparse55_complete rfl
  intro s hv hc
  exact odd_torus_lower 2 2 (by decide) (by decide) hv hc
#print axioms sparse55_exact

end Gossip42
