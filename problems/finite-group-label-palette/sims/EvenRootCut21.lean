import Std

namespace EvenRootCut21

-- All deficits are multiples of four.  Integer inequalities use 2D
-- for the half-bound, and are deliberately independent of graph size.
theorem round_four (D : Int) (hm : D % 4 = 0) (h : -4 < D) : 0 ≤ D := by omega

theorem zero_sector (D q k E : Int) (hq : 2 ≤ q) (hk : k ≤ 4) (hE : 0 ≤ E)
    (hD : q-k+E ≤ D) : -4 < D := by omega

theorem leaf_only (h t : Int) (hh : 1 ≤ h) (ht : 0 ≤ t ∧ t ≤ h) : -8 < (h-4)*t := by
  by_cases H : h ≥ 4
  · have := Int.mul_nonneg (show 0 ≤ h-4 by omega) ht.1
    omega
  · have hs : h=1 ∨ h=2 ∨ h=3 := by omega
    rcases hs with H|H|H <;> subst h <;> omega

theorem mixed_small_center (h t E : Int) (hh : 1 ≤ h ∧ h ≤ 4)
    (ht : 0 ≤ t ∧ t ≤ h) (he : 0 ≤ E) (hf : t=h → 2 ≤ E) :
    -8 < h-4+(h-6)*t+2*E := by
  have hs : h=1 ∨ h=2 ∨ h=3 ∨ h=4 := by omega
  rcases hs with H|H|H|H <;> subst h <;> omega

theorem mixed_large_center (h t E : Int) (hh : 5 ≤ h) (ht : 0 ≤ t ∧ t ≤ h) (he : 0 ≤ E) :
    -8 < h-4+(h-6)*t+2*E := by
  by_cases H : h=5
  · subst h
    omega
  · have := Int.mul_nonneg (show 0 ≤ h-6 by omega) ht.1
    omega

theorem equal_B_weight (b : Int) : (4*b+4) % 8 ≠ (4*b) % 8 := by omega

theorem mixed_B_weight (b c : Int) (hb : b=0 ∨ b=1) (hc : c=0 ∨ c=1) (hne : b≠c) :
    (4*b+2) % 8 ≠ (4*c+2) % 8 := by omega

#print axioms round_four
#print axioms zero_sector
#print axioms leaf_only
#print axioms mixed_small_center
#print axioms mixed_large_center
#print axioms equal_B_weight
#print axioms mixed_B_weight

end EvenRootCut21
