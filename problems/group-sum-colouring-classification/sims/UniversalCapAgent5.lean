import Std

namespace UniversalCapAgent5

-- A tree with smaller part x and signed imbalance q has q+2*x vertices.
-- Counting all edge incidences in its smaller part gives this lower bound.
theorem capacity (q x k : Nat) (hq : 0 < q)
    (h : q + 2*x - 1 ≤ (k+2)*x) : q - 1 ≤ k*x := by
  rw [Nat.add_mul] at h
  omega

-- The degree deficit s in a cut component containing the smaller-side
-- endpoint determines its signed imbalance k*a-s (integer formulation).
theorem cut_deficit (k a s z : Int) (h : z + 2*a + s = (k+2)*a) :
    z = k*a - s := by
  rw [Int.add_mul] at h
  omega

-- When R is 1 mod 3, the saturated degree-five grid has at most
-- two divisors per histogram exponent, with consecutive co-divisors.
theorem cap5_pair (t u : Nat)
    (ht : t%3 = 1 ∨ t%3 = 2) (hu : u%3 = 1 ∨ u%3 = 2)
    (h : 2*(t/3) = 2*(u/3)) : t = u ∨ t+1=u ∨ u+1=t := by
  omega

-- When R is 2 mod 3 the same grid separates every divisor.
theorem cap5_injective (t u : Nat)
    (ht : t%3 = 1 ∨ t%3 = 2) (hu : u%3 = 1 ∨ u%3 = 2)
    (h : 2*(t/3)+(if t%3=2 then 1 else 0) =
         2*(u/3)+(if u%3=2 then 1 else 0)) : t=u := by
  rcases ht with ht | ht <;> rcases hu with hu | hu <;> simp [ht, hu] at h <;> omega

-- Missing marker for the degree-five pure-two exceptional case.
theorem no_cap5_marker (a : Int) : (3*a)%3 ≠ 2 := by omega

theorem no_cap6_marker_two (a s : Int) (hs : 0 ≤ s ∧ s ≤ 1) :
    (4*a-s)%4 ≠ 2 := by omega

theorem no_cap6_marker_three (a : Int) :
    (4*a)%4 ≠ 2 ∧ (4*a)%4 ≠ 3 := by omega

-- If the imbalance is at least twice the least positive permissible
-- imbalance, two additional vertices suffice to keep the smaller witness
-- strictly smaller than any such larger-imbalance candidate.
theorem larger_imbalance (q x z y : Nat) (hq : 2 < q)
    (hz : 2*q ≤ z) (hy : x ≤ y) : q+2*(x+1) < z+2*y := by omega

#print axioms capacity
#print axioms cut_deficit
#print axioms cap5_pair
#print axioms cap5_injective
#print axioms no_cap5_marker
#print axioms no_cap6_marker_two
#print axioms no_cap6_marker_three
#print axioms larger_imbalance

end UniversalCapAgent5
