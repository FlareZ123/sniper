import Std

namespace SpectralTorus12

/-- Rescaled transverse perturbation: with k=m-2 and q=u^k, the exact
Laguerre expression of a*u^m+b factors as claimed. This checks the algebra
without pretending to formalize the analytic blow-up or the torus topology. -/
theorem monomial_perturbation (a b u q m : Rat) :
  (m*a*u*q)*(m*a*u*q) - (a*u*u*q+b)*(m*(m-1)*a*q) =
  m*a*q*(a*u*u*q-(m-1)*b) := by
  grind

/-- A constant perturbation of a multiple zero can be made to have
strictly negative Laguerre form. -/
theorem negative_perturbation (a b u q m : Rat)
    (ha : 0 < a) (hq : 0 < q) (hm : 0 < m)
    (hsmall : a*u*u*q < (m-1)*b) :
    (m*a*u*q)*(m*a*u*q) - (a*u*u*q+b)*(m*(m-1)*a*q) < 0 := by
  rw [monomial_perturbation]
  have hp : 0 < m*a*q := Rat.mul_pos (Rat.mul_pos hm ha) hq
  have hn : a*u*u*q-(m-1)*b < 0 := by grind
  have hh : 0 < -(a*u*u*q-(m-1)*b) := by grind
  have ht := Rat.mul_pos hp hh
  grind

/-- Signed amplitude sums: any signed sum of nonnegative amplitudes
is bounded by their ordinary sum. -/
def signedSum : List (Bool × Rat) → Rat
  | [] => 0
  | (s,a)::xs => (if s then a else -a) + signedSum xs

def amplitude : List (Bool × Rat) → Rat
  | [] => 0
  | (_,a)::xs => a + amplitude xs

theorem signed_bounds (xs : List (Bool × Rat))
    (h : ∀ p ∈ xs, 0 ≤ p.2) :
    -amplitude xs ≤ signedSum xs ∧ signedSum xs ≤ amplitude xs := by
  induction xs with
  | nil => simp [amplitude,signedSum]
  | cons p xs ih =>
    have hp : 0 ≤ p.2 := h p (by simp)
    have ht : ∀ q ∈ xs, 0 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    obtain ⟨hl,hu⟩ := ih ht
    cases p with
    | mk s a =>
      cases s <;> simp [amplitude,signedSum] <;> grind

/-- Strictly dominant extreme amplitude cannot be canceled by the
constant and a signed sum of the remaining amplitudes. -/
theorem dominant_signed_nonzero (A c : Rat) (s : Bool)
    (xs : List (Bool × Rat)) (h : ∀ p ∈ xs, 0 ≤ p.2)
    (hd₁ : A > c + amplitude xs) (hd₂ : A > -c + amplitude xs) :
    c + (if s then A else -A) + signedSum xs ≠ 0 := by
  obtain ⟨hl,hu⟩ := signed_bounds xs h
  cases s <;> simp <;> grind

/-- Weighted dominance is strict when the largest weight strictly
exceeds the weights of all other amplitudes (two aggregated weights). -/
theorem weighted_dominance (A B r R : Rat)
    (hAB : B ≤ A) (hB : 0 ≤ B) (hA : 0 < A) (hr : 0 < R)
    (hRr : r < R) : B*r < A*R := by
  by_cases hb : B=0
  · rw [hb]
    simpa using Rat.mul_pos hA hr
  · have hbpos : 0 < B := by grind
    have hp : 0 < B*(R-r) := Rat.mul_pos hbpos (by grind)
    have h₁ : B*r < B*R := by grind
    have hn : 0 ≤ (A-B)*R := Rat.mul_nonneg (by grind) (by grind)
    have h₂ : B*R ≤ A*R := by grind
    grind

/-- The product of two root moduli strictly inside the unit disk is
less than one; this is the endpoint-coefficient obstruction in a
one-coordinate winding-one slice. -/
theorem root_product (r s : Rat) (hr : 0 ≤ r) (_hs : 0 ≤ s)
    (hr1 : r < 1) (hs1 : s < 1) : r*s < 1 := by
  have hp : 0 ≤ r*(1-s) := Rat.mul_nonneg hr (by grind)
  have hb : r*s ≤ r := by grind
  grind

#print axioms monomial_perturbation
#print axioms negative_perturbation
#print axioms signed_bounds
#print axioms dominant_signed_nonzero
#print axioms weighted_dominance
#print axioms root_product

end SpectralTorus12
