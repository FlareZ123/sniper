import Lean

/-! Finite algebra used in the compact-inner and convex-filtration lemmas.
The measure-theoretic and geometric hypotheses are supplied by the paper,
not asserted as formalized here. -/

namespace ConvexFiltrationAgent1

/-- A finite collection of disjoint equal-volume copies gives a packing bound.
The common denominator of the homothety volume factor is `den`. -/
theorem pack_scaled_nat (n den mass total : Nat)
    (h : n * mass ≤ den * total) (_hden : den > 0) :
    n * mass / den ≤ total := by
  exact Nat.div_le_of_le_mul (by simpa [Nat.mul_comm] using h)

/-- A countable mixture is handled via its finite partial sums. This exact
finite version is the mass inequality on the atomic core. -/
theorem atomic_core_bound (sourceAtomic targetAtomic hitAtomic missAtomic : Nat)
    (hmass : hitAtomic + missAtomic = sourceAtomic)
    (hcap : hitAtomic ≤ targetAtomic) :
    sourceAtomic - targetAtomic ≤ missAtomic := by
  omega

/-- If every increment in a finite nonnegative sum is at most its cap,
the total is at most the sum of caps. -/
theorem list_mass_bound (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ p.2) :
    (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs : ∀ q ∈ ps, q.1 ≤ q.2 := fun q hq => h q (by simp [hq])
    have hrest := ih hs
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Exact rational rearrangement of the normalized convex-order margin:
if b ≤ (1-eta)*a and epsilon*H ≤ eta, the residual target test
is at least b, and thus at least (1-epsilon)*b. -/
theorem residual_margin (a b eta eps H : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (he : 0 ≤ eps)
    (hm : b ≤ (1-eta)*a) (hr : eps*H ≤ eta) :
    (1-eps)*b ≤ (1-eps*H)*a := by
  have h1 : (1-eps)*b ≤ b := by
    have := Rat.mul_nonneg he hb
    grind
  have h2 : (1-eta)*a ≤ (1-eps*H)*a := by
    have h := Rat.mul_le_mul_of_nonneg_right hr ha
    grind
  grind

/-- The anchor mixture has the prescribed barycenter. This identity is
coordinatewise; the paper uses a measurable barycentric selection. -/
theorem anchor_barycenter (x b z theta : Rat)
    (h : (1-theta)*z = x-theta*b) :
    theta*b+(1-theta)*z = x := by grind

/-- A fixed positive reference fraction preserves full support; only this
arithmetic positivity statement is kernel checked here. -/
theorem reserve_positive (eps theta m rest : Rat)
    (he : 0 < eps) (ht : 0 < theta) (hm : 0 < m) (hr : 0 ≤ rest) :
    0 < eps*theta*m+rest := by
  have h1 := Rat.mul_pos he ht
  have h2 := Rat.mul_pos h1 hm
  grind

#print axioms pack_scaled_nat
#print axioms atomic_core_bound
#print axioms list_mass_bound
#print axioms residual_margin
#print axioms anchor_barycenter
#print axioms reserve_positive

end ConvexFiltrationAgent1
