import Std

namespace BallisticLinearDeterm13

-- A pure favorable max shift is bounded by its linearized tail update:
-- the unfavorable quadratic contribution is absorbed by the favorable one.
theorem pure_quadratic_absorption (p y z : Rat)
    (hp : 1/2 ≤ p) (hp1 : p ≤ 1) (hz : 0 ≤ z) (hzy : z ≤ y) :
    p*(2*y-y*y)+(1-p)*z*z ≤ 2*p*y := by
  have hy : 0 ≤ y := Rat.le_trans hz hzy
  have hsq : z*z ≤ y*y := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hzy hz
    have h2 := Rat.mul_le_mul_of_nonneg_left hzy hy
    grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hsq (show 0 ≤ 1-p by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right (show 1-p ≤ p by grind) (Rat.mul_nonneg hy hy)
  grind

-- If the exponential tail is capped at one, the correction to the
-- untruncated OR polynomial is a square, supported where the cap is active.
def clippedOR (w : Rat) : Rat := if w ≤ 1 then 2*w-w*w else 1

def posPart (w : Rat) : Rat := if 0 ≤ w then w else 0

theorem clipped_or_identity (w : Rat) :
    clippedOR w = 2*w-w*w+(posPart (w-1))*(posPart (w-1)) := by
  unfold clippedOR posPart
  by_cases h : w ≤ 1
  · split <;> grind
  · have h' : 1 ≤ w := by grind
    split <;> grind

theorem clipped_square_bound (a E u : Rat)
    (hE : 1 ≤ E) (ha : a ≤ E) (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    posPart (a*u-1)*posPart (a*u-1) ≤ u*u*(E-1)*(E-1) := by
  have h0 : 0 ≤ u*(E-1) := Rat.mul_nonneg hu (show 0 ≤ E-1 by grind)
  have h1 := Rat.mul_le_mul_of_nonneg_right ha hu
  have h2 : a*u-1 ≤ u*(E-1) := by grind
  have h3 : 0 ≤ posPart (a*u-1) := by
    unfold posPart
    split <;> grind
  have h4 : posPart (a*u-1) ≤ u*(E-1) := by
    unfold posPart
    split <;> grind
  have h5 := Rat.mul_le_mul_of_nonneg_right h4 h3
  have h6 := Rat.mul_le_mul_of_nonneg_left h4 h0
  grind

-- A fully integrable residual is absorbed by the negative quadratic term.
theorem linear_absorption (S L u D C p theta E I : Rat)
    (hu : 0 ≤ u) (hD : p*C+2*p*theta*theta*E*I ≤ D)
    (hS : S ≤ L*u+u*u*(-D+p*C+2*p*theta*theta*E*I)) :
    S ≤ L*u := by
  have h := Rat.mul_le_mul_of_nonneg_left (show -D+p*C+2*p*theta*theta*E*I ≤ 0 by grind) (Rat.mul_nonneg hu hu)
  grind

-- For a merely vanishing residual, split the weighted integral at 1/theta.
-- hI is theta*u*(I-J) <= r, i.e. the tail integral bound with no division.
theorem split_absorption (S L u D C p theta E I J r : Rat)
    (hu : 0 ≤ u) (hp : 0 ≤ p) (htheta : 0 ≤ theta) (hE : 0 ≤ E)
    (hI : theta*u*(I-J) ≤ r)
    (hD : p*C+2*p*theta*theta*E*J ≤ D)
    (hS : S ≤ L*u+u*u*(-D+p*C+2*p*theta*theta*E*I)) :
    S ≤ (L+2*p*theta*E*r)*u := by
  have h0 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ 2*p by grind) htheta) hE) hu
  have h1 := Rat.mul_le_mul_of_nonneg_left hI h0
  have h2 := Rat.mul_le_mul_of_nonneg_left (show -D+p*C+2*p*theta*theta*E*J ≤ 0 by grind) (Rat.mul_nonneg hu hu)
  grind

-- Uniform in p>=1/2: the negative quadratic coefficient is minimized at
-- criticality when Aexp and Bexp are nonnegative expectations.
theorem critical_deficit (p Aexp Bexp : Rat)
    (hp : 1/2 ≤ p) (ha : 0 ≤ Aexp) (hb : 0 ≤ Bexp) :
    (Aexp-Bexp)/2 ≤ p*Aexp-(1-p)*Bexp := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hp ha
  have h2 := Rat.mul_le_mul_of_nonneg_right (show 1-p ≤ 1/2 by grind) hb
  grind

end BallisticLinearDeterm13

#print axioms BallisticLinearDeterm13.pure_quadratic_absorption
#print axioms BallisticLinearDeterm13.clipped_or_identity
#print axioms BallisticLinearDeterm13.clipped_square_bound
#print axioms BallisticLinearDeterm13.linear_absorption
#print axioms BallisticLinearDeterm13.split_absorption
#print axioms BallisticLinearDeterm13.critical_deficit
