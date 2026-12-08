import Std

namespace CircleLine101

-- Polynomial identities over arbitrary commutative rings, not just integers.
theorem norm_factor {R : Type} [Lean.Grind.CommRing R] (e f A c : R) :
  ((f^2-e^2)*A+f^2*e^2*c^2-1)^2-4*A*e^2*(1+f^2*c)^2 =
  ((1+e*f*c)^2-A*(e-f)^2)*((1-e*f*c)^2-A*(e+f)^2) := by
  grind
#print axioms norm_factor

theorem line_factor {R : Type} [Lean.Grind.CommRing R] (e f a b c : R) :
  ((1-e^2*f^2)*c+f^2*b^2-e^2*a^2)^2+4*c*e^2*(a-f^2*b)^2 =
  ((1-e*f)^2*c+(e*a-f*b)^2)*((1+e*f)^2*c+(e*a+f*b)^2) := by
  grind
#print axioms line_factor

theorem norm_symmetric {R : Type} [Lean.Grind.CommRing R] (e f A c : R) :
  ((f-e)*A+f*e*c^2-1)^2-4*A*e*(1+f*c)^2 =
  ((e-f)*A+e*f*c^2-1)^2-4*A*f*(1+e*c)^2 := by grind
#print axioms norm_symmetric

theorem norm_equal {R : Type} [Lean.Grind.CommRing R] (e A c : R) :
  (e^2*c^2-1)^2-4*A*e*(1+e*c)^2 =
  (1+e*c)^2*((1-e*c)^2-4*A*e) := by grind
#print axioms norm_equal

-- The two possibilities for identical line-root polynomials after taking
-- square roots of their equal normalized coefficients.
theorem line_equiv_plus {R : Type} [Lean.Grind.CommRing R] (l e f : R) :
  l*(1-e*f)-(1-l^2*e*f)=(l-1)*(1+l*e*f) := by grind
#print axioms line_equiv_plus

theorem line_equiv_minus {R : Type} [Lean.Grind.CommRing R] (l e f : R) :
  l*(1-e*f)+(1-l^2*e*f)=(l+1)*(1-l*e*f) := by grind
#print axioms line_equiv_minus

theorem norm_sum_sq {R : Type} [Lean.Grind.CommRing R]
  (e f g h : R) (hp : e*f=g*h) (hd : (e-f)^2=(g-h)^2) :
  (e+f)^2=(g+h)^2 := by grind
#print axioms norm_sum_sq

-- Rational inequalities certifying the concrete field-size cutoffs.
theorem r3_cutoff (q : Nat) (hq : 52213<=q) :
  800<q ∧ 225^2*q < (q-800)^2 := by
  constructor
  · omega
  · have h1 : 51413<=q-800 := by omega
    have h2 := Nat.mul_le_mul_left (q-800) h1
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    omega
#print axioms r3_cutoff

theorem r4_cutoff (q : Nat) (hq : 51431419<=q) :
  18432<q ∧ 7169^2*q < (q-18432)^2 := by
  constructor
  · omega
  · have h1 : 51412987<=q-18432 := by omega
    have h2 := Nat.mul_le_mul_left (q-18432) h1
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    omega
#print axioms r4_cutoff

end CircleLine101
