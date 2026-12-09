import Std
namespace ForestTailAgent8

/-- Half-charging the two counted hull edges of each ineffective singleton. -/
theorem forest_charge (D g e h multi single c active hc : Int)
    (hd : D ≤ g-1-e) (he : e ≥ g-h+multi+hc)
    (hs : 2*single ≤ 2*hc)
    (hh : h ≤ c+active+multi+single) : D ≤ c+active-1 := by
  omega

/-- Real-tail margin, with everything scaled by 5. -/
theorem tail_margin (m h1 h2 h3 constant : Int)
    (hm : 3 ≤ m) (h₁ : 20*m-40 ≤ h1)
    (h₂ : 80*m-120 ≤ h2) (h₃ : 208*m-400 ≤ h3)
    (hc : constant ≤ 80*m+35) : constant < h1+h2+h3 := by
  omega

/-- At least two small leaves if four branches have total leaf mass < d-b2. -/
theorem four_small (d b b2 a l1 l2 l3 : Int)
    (hb : b2=d-2*b) (hr : 8*b ≤ 3*d) (ha : 0 < a)
    (h1 : b2 < l1) (h2 : b2 < l2) (h3 : b2 < l3)
    (ht : a+l1+l2+l3 < d-b2) : False := by
  omega

/-- D=27 remaining b after the four-branch real criterion. -/
theorem d27_range (b : Int) (h : 2*b<27) (hh : 3*27 < 8*b) :
    11 ≤ b ∧ b ≤ 13 := by omega

theorem xA_bound : 2*15^3 < (19:Nat)^3 := by decide
theorem incoming_bound : 128*15^9 < (26:Nat)^9 := by decide
theorem outward1_bound : 16*5^3 < (13:Nat)^3 := by decide
theorem outward2_bound : 1024*5^9 < (11:Nat)^9 := by decide
theorem leaf_bound : 2*5^6 < (6:Nat)^6 := by decide
theorem kernel_bound : (4*32*8:Nat) < 17*(3*7*3) := by decide
theorem survival_bound : 20*(13*11-8*6) > (13:Nat)*(13*11) := by decide

end ForestTailAgent8
#print axioms ForestTailAgent8.forest_charge
#print axioms ForestTailAgent8.tail_margin
#print axioms ForestTailAgent8.four_small
#print axioms ForestTailAgent8.d27_range
#print axioms ForestTailAgent8.xA_bound
#print axioms ForestTailAgent8.incoming_bound
#print axioms ForestTailAgent8.outward1_bound
#print axioms ForestTailAgent8.outward2_bound
#print axioms ForestTailAgent8.leaf_bound
#print axioms ForestTailAgent8.kernel_bound
#print axioms ForestTailAgent8.survival_bound
