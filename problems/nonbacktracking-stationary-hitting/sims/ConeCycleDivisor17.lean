import Std.Tactic

-- Algebraic identities used by the generalized diagonal-pole divisor proof.
-- f is the regular complement degree; f=2 is the cycle case.
theorem cross_fixed_constant (X b f : Int) :
    let u := X-1-f
    let q := b+1
    let m := X-b-f
    (X-b)*(u+q)-X*m*q = b*(2*f-(X-1)*m) := by
  simp
  grind

theorem raw_denominator_difference (s d e : Int) :
    (s*e-s-e)-(d*e-d-e) = (s-d)*(e-1) := by
  grind

theorem raw_denominator_shift_two (s e : Int) :
    s*e-s-e = (s-1)*(e-2)+(s-2) := by
  grind

theorem raw_denominator_product (s e : Int) :
    s*e-s-e = (s-1)*(e-1)-1 := by
  grind

theorem cross_linear_relation (X b q u m s d e : Int)
    (hs : b*s = X*(d-m)) (he : u*e = q*d) :
    b*q*s - X*u*e = -X*q*m := by
  grind

theorem denominator_quadratic (A B C s e : Int) (h : A*s = B*e-C) :
    A*(s*e-s-e) = B*e^2-(A+B+C)*e+C := by
  grind

theorem denominator_discriminant (A B C s e : Int) (h : A*s = B*e-C) :
    (2*B*e-(A+B+C))^2 =
      (A+B+C)^2+4*B*(A*(s*e-s-e)-C) := by
  grind

theorem half_finite_quadratic (h d0 e0 n : Int) :
    let s := 2*d0*n-2*(h-2)
    let e := e0*n
    s*e-s-e =
      2*d0*e0*n^2-((2*h-3)*e0+2*d0)*n+2*(h-2) := by
  simp
  grind

-- Exact rational comparisons in the sine lower polynomial.
theorem sine_cubic_coefficient :
    (22:Nat)^3 * 50 * 3 < 157 * 5 * 7^3 * 6 := by decide

theorem sine_quintic_coefficient :
    (157:Nat)^5 * 50 * 5 > 157 * 4 * 50^5 * 120 := by decide

theorem sine_septic_coefficient :
    (22:Nat)^7 * 50 * 5 < 157 * 7^7 * 5040 := by decide

#print axioms cross_fixed_constant
#print axioms raw_denominator_difference
#print axioms raw_denominator_shift_two
#print axioms raw_denominator_product
#print axioms cross_linear_relation
#print axioms denominator_quadratic
#print axioms denominator_discriminant
#print axioms half_finite_quadratic
#print axioms sine_cubic_coefficient
#print axioms sine_quintic_coefficient
#print axioms sine_septic_coefficient
