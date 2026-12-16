import Gossip42

namespace Gossip42
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def s3_3 : Schedule (3*3) := [
  partner [(0,1),(2,8),(3,4),(6,7)],
  partner [(0,2),(1,4),(3,6),(5,8)],
  partner [(1,7),(2,8),(3,6),(4,5)],
  partner [(0,6),(1,2),(3,4),(5,8)],
  partner [(0,1),(3,6),(4,5),(7,8)]
]

theorem s3_3_valid : Valid (torusEdge 3 3) s3_3 := valid_of_check (by decide)
theorem s3_3_complete : Complete s3_3 := complete_of_check (by decide)
theorem s3_3_exact : Exact 3 3 5 := by
  apply exact_of_witness (t:=5) s3_3_valid s3_3_complete rfl
  intro s hv hc
  have H := odd_size_bound (n:=9) (by decide) (by decide) hv hc
  apply Nat.le_of_not_gt
  intro hn
  have P := Nat.pow_le_pow_right (by decide : 0<2) (show s.length-1≤3 by omega)
  omega
#print axioms s3_3_exact

end Gossip42
