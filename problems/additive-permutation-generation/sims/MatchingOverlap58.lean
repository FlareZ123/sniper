import Lean

-- All scalars are integer-scaled.  The combinatorial packing and probability
-- arguments are supplied in the written manuscript; these are algebra checks.
def g0 (r q : Int) : Int := (6*q-5*r-1)*(2*q-r)

def g (r q l : Int) : Int :=
  -6*r*l - 2*r*q + 11*l*l + 2*l*q + l + 3*q*q - q

theorem overlap_packing_expansion (r q e : Int) :
    g r q (r-q-e) = g0 r q + (20*q-16*r-1)*e + 11*e*e := by
  unfold g g0
  grind

theorem overlap_center_expansion (r q c : Int) :
    g0 (r-c) q + g0 (r+c) q = 2*g0 r q + 10*c*c := by
  unfold g0
  grind

theorem overlap_square_expansion (c e : Int) :
    11*(11*e*e-16*c*e)+64*c*c = (11*e-8*c)*(11*e-8*c) := by
  grind

theorem overlap_threshold_pos (r q : Int) (hr : 0 ≤ r)
    (hq : 5*r+1 < 6*q) : 0 < g0 r q := by
  unfold g0
  exact Int.mul_pos (by omega) (by omega)

theorem overlap_threshold_base (r q : Int) (hr : 0 ≤ r)
    (hq : 5*r+1 < 6*q) : 0 ≤ 20*q-16*r-1 := by
  omega

theorem overlap_packing_bound (r q c e₁ e₂ : Int)
    (hr : 0 ≤ r) (hc : 0 ≤ c) (h₁ : 0 ≤ e₁) (h₂ : 0 ≤ e₂)
    (hineq : g (r-c) q (r-c-q-e₁) + g (r+c) q (r+c-q-e₂) ≤ 0) :
    6*q ≤ 5*r+1 := by
  by_cases hq0 : 6*q ≤ 5*r+1
  · exact hq0
  exfalso
  have hq : 5*r+1 < 6*q := by omega
  have hp := overlap_threshold_pos r q hr hq
  have hb := overlap_threshold_base r q hr hq
  have hm₁ : 0 ≤ (20*q-16*r-1+16*c)*e₁ := Int.mul_nonneg (by omega) h₁
  have hm₂ : 0 ≤ (20*q-16*r-1)*e₂ := Int.mul_nonneg hb h₂
  have hs₁ : 0 ≤ e₁*e₁ := Int.mul_nonneg h₁ h₁
  have hs₂ : 0 ≤ (11*e₂-8*c)*(11*e₂-8*c) := by simpa [Int.pow_succ] using Int.sq_nonneg (11*e₂-8*c)
  have hs₃ : 0 ≤ c*c := Int.mul_nonneg hc hc
  rw [overlap_packing_expansion, overlap_packing_expansion] at hineq
  have heq : 11*((g0 (r-c) q + (20*q-16*(r-c)-1)*e₁ + 11*e₁*e₁) +
                    (g0 (r+c) q + (20*q-16*(r+c)-1)*e₂ + 11*e₂*e₂)) =
      22*g0 r q + 46*(c*c) + 11*((20*q-16*r-1+16*c)*e₁) + 121*(e₁*e₁) +
      11*((20*q-16*r-1)*e₂) + (11*e₂-8*c)*(11*e₂-8*c) := by
    unfold g0
    grind
  omega

theorem overlap_convex_bound (r h D E : Int)
    (h1 : 6*D ≥ 6*r+h-E) (h2 : 6*D ≥ 7*r-4*h-E) :
    30*D ≥ 31*r-5*E := by omega

#print axioms overlap_packing_expansion
#print axioms overlap_center_expansion
#print axioms overlap_square_expansion
#print axioms overlap_threshold_pos
#print axioms overlap_threshold_base
#print axioms overlap_convex_bound

#print axioms overlap_packing_bound
