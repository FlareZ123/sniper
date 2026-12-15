import Std

namespace QuadrangulationReview49

/-- Exact quartic identity used in the short-perimeter positivity estimate. -/
theorem mixed_quartic_identity (y z : Rat) :
    2 * (8*y^4 - 3*y^2*z^2 + 3*z^4) =
      3*(y^2-z^2)^2 + 13*y^4 + 3*z^4 := by
  grind

/-- The homothety contraction parameter satisfies L(1-lambda)=2a. -/
theorem strip_slope_identity (a b c L lam : Rat)
    (hL : L = a+b+c) (hlam : L*lam = b+c-a) :
    L*(1-lam) = 2*a := by
  grind

/-- The perimeter of a homothetic strip is L times its affine scale increment. -/
theorem strip_perimeter_factor (a b c L lam r s p : Rat)
    (hL : L = a+b+c) (hlam : L*lam = b+c-a)
    (hstrip : L*s - (b+c-a)*r = p) :
    L*(s-lam*r) = p := by
  grind

/-- The terminal-scale equation used in the homothetic strip construction. -/
theorem terminal_scale_identity (a q t l : Rat)
    (h : t*((1-l)*q + 2*a*l) = 2*a)
    (ha : (2*a:Rat) ≠ 0) :
    l*t + t*q*(1-l)/(2*a) = 1 := by
  grind

/-- Geometric-series factor for the strip recurrence. -/
def geomSum (q : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => geomSum q n * q + 1

/-- Iterating r_(i+1) = r_i*q + c gives a closed form. -/
def stripIter (q c : Nat) : Nat → Nat → Nat
  | 0, r => r
  | n+1, r => stripIter q c n r * q + c

theorem stripIter_closed (q c r : Nat) (n : Nat) :
    stripIter q c n r = r*q^n + c*geomSum q n := by
  induction n with
  | zero => simp [stripIter, geomSum]
  | succ n ih =>
      simp [stripIter, geomSum, ih, Nat.pow_succ]
      simp only [Nat.add_mul, Nat.mul_add]
      ac_rfl

#print axioms mixed_quartic_identity
#print axioms strip_slope_identity
#print axioms strip_perimeter_factor
#print axioms terminal_scale_identity
#print axioms stripIter_closed

end QuadrangulationReview49
