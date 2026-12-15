import Std

set_option warningAsError true

namespace SharpHazard74

/-- The denominator of the negative eigen-tilt hazard. -/
def R (q x : Rat) : Rat := q * (1 - 2*x) + x

theorem R_ge_q_survival (q x : Rat) (hq : q ≤ 1) (hx : 0 ≤ x) :
    q * (1-x) ≤ R q x := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-q by grind) hx
  unfold R
  grind

theorem R_le_survival (q x : Rat) (hq : q ≤ 1) (hx : 2*x ≤ 1) :
    R q x ≤ 1-x := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-q by grind) (show 0 ≤ 1-2*x by grind)
  unfold R
  grind

theorem R_positive (q x : Rat) (hq : 0 < q) (hq1 : q ≤ 1)
    (hx : 0 ≤ x) (hx1 : 2*x ≤ 1) : 0 < R q x := by
  have hs : 0 < 1-x := by grind
  have h := Rat.mul_pos hq hs
  have h2 := R_ge_q_survival q x hq1 hx
  grind

/-- Below M, p<=1 and T>=1-x. This implies p R<=T. -/
theorem negative_hazard_low (q x p survival : Rat)
    (hq : q ≤ 1) (hx : 2*x ≤ 1) (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (hT : 1-x ≤ survival) : p * R q x ≤ survival := by
  have h := Rat.mul_le_mul_of_nonneg_left (R_le_survival q x hq hx) hp
  have h2 := Rat.mul_le_mul_of_nonneg_right hp1 (show 0 ≤ 1-x by grind)
  grind

/-- Multiplication form of the exact negative-tilt hazard at/above M. -/
theorem negative_hazard_middle (q x p survival : Rat)
    (h : survival = p * R q x) : p * R q x = survival := h.symm

/-- In the high half of the unit interval the negative-tilt density is <=2.
    Here A=exp(F(1/2)), B=exp(F(M)), and lambda=q/A>=1/2. -/
theorem negative_high_density (A B q : Rat)
    (hA : 0 ≤ A) (hAB : A ≤ B) (hB : 0 ≤ B)
    (hLambda : A ≤ 2*q) : A*A ≤ 2*q*B := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hAB hA
  have h2 := Rat.mul_le_mul_of_nonneg_right hLambda hB
  grind

/-- Positive-tilt reference prefix density squared is at most 2q,
    after clearing the positive pressure denominator. -/
theorem positive_prefix_square (q lam : Rat)
    (hq : 0 ≤ q) (hlam : q ≤ 2*lam*lam) :
    q*q ≤ 2*q*lam*lam := by
  have h := Rat.mul_le_mul_of_nonneg_left hlam hq
  grind

/-- Coefficients of (1-z)^(-1) times a nonnegative series are increasing. -/
theorem positive_prefix_monotone (a next g : Rat) (hg : 0 ≤ g)
    (h : next = a+g) : a ≤ next := by grind

/-- A crossing gap and the wholly high gaps have total conditional success
    probability <= 2 eps + 2 sqrt eps <= 3 sqrt eps. -/
theorem high_endpoint_gate (r : Rat) (hr : 0 ≤ r) (hr1 : 2*r ≤ 1) :
    2*r*r+2*r ≤ 3*r := by
  have h := Rat.mul_le_mul_of_nonneg_right hr1 hr
  grind

/-- If the high queue is empty, the number of created endpoints above the
    cut is at least m; two endpoints per successful step imply 2J>=m. -/
theorem high_steps (m low high J : Nat)
    (hcount : low+high=2*m) (hempty : low≤m) (hsuccess : high≤2*J) :
    m≤2*J := by omega

/-- The convex chord upper bound for a single endpoint displacement. -/
theorem displacement_chord_pos (u v : Rat) (hu : 0 ≤ u) (hv : v ≤ 1) :
    v-u ≤ (1-u)*v + u*(1-v) := by
  have h := Rat.mul_nonneg hu (show 0 ≤ 1-v by grind)
  grind

theorem displacement_chord_neg (u v : Rat) (hu : u ≤ 1) (hv : 0 ≤ v) :
    u-v ≤ (1-u)*v + u*(1-v) := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-u by grind) hv
  grind

/-- The two mean endpoints are 1/3 and 2/3, hence the expected chord
    bound is exactly one for every selected position u. -/
theorem two_endpoint_mean (u a b : Rat) (hab : a+b=1) :
    ((1-u)*a + u*(1-a)) + ((1-u)*b + u*(1-b)) = 1 := by grind

/-- The sharper per-split coefficient exactly cancels the entropy mean. -/
theorem entropy_mean_cancel (t m : Rat) :
    t*m - (3*t/2)*(2*m/3) = 0 := by grind

/-- The deterministic residual budget used by the product supermartingale. -/
theorem compensator_sign (s y t : Rat) (ht : 0 ≤ t) (h : y ≤ s) :
    0 ≤ t*s-t*y := by
  have h1 := Rat.mul_le_mul_of_nonneg_left h ht
  grind

/-- On any cutoff R, an actual/comparator mismatch in the upper half
    entails at least one previous cumulative queue being empty at R. -/
theorem high_mismatch (actual comparator cutActual cutComparator : Nat)
    (ha : cutActual ≤ actual) (hc : cutComparator ≤ comparator)
    (hm : (actual=0 ∧ 0<comparator) ∨ (comparator=0 ∧ 0<actual)) :
    cutActual=0 ∨ cutComparator=0 := by omega

#print axioms R_ge_q_survival
#print axioms R_le_survival
#print axioms R_positive
#print axioms negative_hazard_low
#print axioms negative_hazard_middle
#print axioms negative_high_density
#print axioms positive_prefix_square
#print axioms positive_prefix_monotone
#print axioms high_endpoint_gate
#print axioms high_steps
#print axioms displacement_chord_pos
#print axioms displacement_chord_neg
#print axioms two_endpoint_mean
#print axioms entropy_mean_cancel
#print axioms compensator_sign
#print axioms high_mismatch
end SharpHazard74
