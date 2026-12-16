import Std

namespace OddRootCut21

-- All numbers are integral, with the factor deficit scaled by 3 (odd)
-- or 2 (even). The graph-theoretic reductions are in the manuscript.
theorem leaves_small (h t k : Int)
    (hh : h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8)
    (ht : 0 ≤ k ∧ k ≤ t) (hk : 2*k ≤ h) :
    -12 < (h-3)*t-6*k := by
  rcases hh with z|z|z|z|z|z <;> subst h <;> omega

theorem leaves_large (h t k : Int) (hh : 9 ≤ h)
    (ht : 0 ≤ k ∧ k ≤ t) : -12 < (h-3)*t-6*k := by
  have hm : 0 ≤ (h-9)*t := Int.mul_nonneg (by omega) (by omega)
  rw [Int.sub_mul] at hm
  rw [Int.sub_mul]
  omega

theorem high_center_small (h t k E : Int)
    (hh : h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8)
    (ht : 0 ≤ k ∧ k ≤ t ∧ t ≤ h) (hk : 2*k ≤ h)
    (hp : 0 ≤ E) (hp1 : k ≤ 3 → 2*k ≤ E)
    (hp2 : 3 ≤ k → 6 ≤ E) :
    -12 < h-9+(h-5)*t-6*k+3*E := by
  rcases hh with z|z|z|z|z <;> subst h <;> omega

theorem low_center_small (h t k E : Int)
    (hh : h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ h=9 ∨ h=10)
    (ht : 0 ≤ k ∧ k ≤ t ∧ t ≤ h) (hk : 2*k < h)
    (hp : 0 ≤ E) : -12 < h-3+(h-5)*t-6*k+3*E := by
  rcases hh with z|z|z|z|z|z|z <;> subst h <;> omega

theorem high_center_medium (h t k E : Int)
    (hh : h=9 ∨ h=10) (ht : 0 ≤ k ∧ k ≤ t)
    (hk : 2*k ≤ h) (hp : 0 ≤ E) :
    -12 < h-9+(h-5)*t-6*k+3*E := by
  rcases hh with z|z <;> subst h <;> omega

theorem center_large (h t k E a : Int)
    (hh : 11 ≤ h) (ht : 0 ≤ k ∧ k ≤ t)
    (ha : a=1 ∨ a=3) (hp : 0 ≤ E) :
    -12 < h-3*a+(h-5)*t-6*k+3*E := by
  have hm : 0 ≤ (h-11)*t := Int.mul_nonneg (by omega) (by omega)
  rw [Int.sub_mul] at hm
  rw [Int.sub_mul]
  omega

theorem cubic_high (t k E extra : Int)
    (ht : 0 ≤ k ∧ k ≤ 1 ∧ k ≤ t ∧ t ≤ 3)
    (hp : 2*k ≤ E) (he : 0 ≤ extra)
    (hbad : -6-2*t-6*k+3*E+extra ≤ -12) :
    t=3 ∧ E=2*k ∧ extra=0 := by omega

theorem cubic_low (t k E : Int)
    (ht : 0 ≤ k ∧ k ≤ 1 ∧ k ≤ t ∧ t ≤ 3)
    (hp : 0 ≤ E) (hfull : t=3 → k=1 → 2 ≤ E) :
    -12 < -2*t-6*k+3*E := by omega

-- Equality in the component bound for the full star: no excess cut
-- incidences and each counted root-containing component has cut three.
theorem cubic_tight (delta q k E D : Int)
    (hc : 6 ≤ delta) (hq : 3*q ≤ delta)
    (hk : k=4+2 ∨ k=4+4) -- actual magnitude total is 6 or 8
    (hpen : k-6 ≤ E) (hD : D = delta-2*q-k+E)
    (hbad : D ≤ -4) : delta=6 ∧ q=2 ∧ E=k-6 ∧ D= -4 := by omega

theorem degree_two_tight (delta q E D : Int)
    (hc : 3 ≤ delta) (hq : 3*q ≤ delta) (hp : 0 ≤ E)
    (hD : D=delta-2*q-5+E) (hbad : D ≤ -4) :
    delta=3 ∧ q=1 ∧ E=0 ∧ D= -4 := by omega

-- At an active cubic end, its passive incidence degree is even. At an
-- adjacent internal degree-two star there is exactly one passive boundary
-- stub, hence a bundle crossing from the cubic end must be empty.
theorem even_bundle_zero (b : Int) (hb : 0 ≤ b ∧ b ≤ 1)
    (he : b%2=0) : b=0 := by omega

theorem odd_bundle_one (b : Int) (hb : 0 ≤ b ∧ b ≤ 1)
    (ho : b%2=1) : b=1 := by omega

theorem even_star_four (h t extra E : Int)
    (hh : h=4 ∨ h=5) (ht : 0 ≤ t ∧ t ≤ h)
    (he : 0 ≤ extra) (hp : 0 ≤ E)
    (hfull : h=4 → t=4 → 0 < extra+2*E) :
    -8 < h+(h-2)*t+extra-4*(t+1)+2*E := by
  rcases hh with z|z <;> subst h <;> omega

theorem even_star_large (h t : Int) (hh : 6 ≤ h) (ht : 0 ≤ t) :
    -8 < h+(h-2)*t-4*(t+1) := by
  have hm : 0 ≤ (h-6)*t := Int.mul_nonneg (by omega) ht
  rw [Int.sub_mul] at hm
  rw [Int.sub_mul]
  omega

#print axioms leaves_small
#print axioms leaves_large
#print axioms high_center_small
#print axioms low_center_small
#print axioms high_center_medium
#print axioms center_large
#print axioms cubic_high
#print axioms cubic_low
#print axioms cubic_tight
#print axioms degree_two_tight
#print axioms even_bundle_zero
#print axioms odd_bundle_one
#print axioms even_star_four
#print axioms even_star_large
end OddRootCut21
