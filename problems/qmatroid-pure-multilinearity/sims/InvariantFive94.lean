import Std

namespace InvariantFive94

-- Scalar consequences only: geometric hypotheses are proved in the manuscript.
theorem r_moment (n2 n3 n4 b : Nat)
    (ht : n2 + n3 + n4 = 63)
    (hm : 7*n2 + 3*n3 + n4 = 93 + 4*b) :
    3*n2 + n3 = 15 + 2*b := by omega

theorem rx_moment (n2 n3 n4 b : Nat)
    (ht : n2 + n3 + n4 = 511)
    (hm : 7*n2 + 3*n3 + n4 = 961 + 32*b) :
    3*n2 + n3 = 225 + 16*b := by omega

theorem dual_rank2 (a1 a2 a3 n2 : Nat)
    (h : 7*a1 + 3*a2 + a3 = 105)
    (g : n2 = 35*a1 + 7*a2 + a3) :
    n2 = 105 + 28*a1 + 4*a2 := by omega

theorem plane_bound (d e l i : Nat)
    (hquot : l + e = d) (hdim : l <= i + 3)
    (hcap : i + e <= 1) : d <= 4 := by omega

theorem hole_saturation (a b : Nat)
    (ha : a = 1 ∨ a = 3 ∨ a = 7)
    (hb : b = 1 ∨ b = 3 ∨ b = 7)
    (hs : a + b = 8) :
    (a = 1 ∧ b = 7) ∨ (a = 7 ∧ b = 1) := by omega

theorem shared_hole_rank1 (r s h a : Nat)
    (hh : h >= 3) (hd : r + s + h <= 2 + a) :
    a >= 1 + r + s := by omega

theorem no_intersecting_shared_hole (r s h : Nat)
    (hh : h >= 3) (hd : r + s + h <= 1) : False := by omega

theorem rank1free_r2_cap (n2 n3 : Nat)
    (hm : 3*n2 + n3 = 15) : n2 <= 5 := by omega

theorem rank1free_rx2_cap (n2 n3 : Nat)
    (hm : 3*n2 + n3 = 225) : n2 <= 75 := by omega

#print axioms r_moment
#print axioms rx_moment
#print axioms dual_rank2
#print axioms plane_bound
#print axioms hole_saturation
#print axioms shared_hole_rank1
#print axioms no_intersecting_shared_hole
#print axioms rank1free_r2_cap
#print axioms rank1free_rx2_cap

end InvariantFive94
