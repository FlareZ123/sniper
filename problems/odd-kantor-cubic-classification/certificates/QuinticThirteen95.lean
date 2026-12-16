import Lean

/-! Universal scalar identities for the F13 quintic ceiling. The formal
polynomial interpolation, invariant-factor, rank and finite-geometry proof
is written separately. -/
namespace QuinticThirteen95
open Lean.Grind
variable {K : Type} [Field K]

def oddRel (h b c d : K) : K := 25*h^2*d-15*h*b*c+4*b^3
def branchRel (lam h b c e : K) : K :=
  125*h^3*e-25*lam*h^2*c^2-(15-20*lam)*h*b^2*c-(4*lam-5)*b^4

theorem odd_translation (h b c d t : K) :
  oddRel h (b+5*h*t) (c+4*b*t+10*h*t^2)
    (d+3*c*t+6*b*t^2+10*h*t^3) = oddRel h b c d := by
  unfold oddRel
  grind

theorem branch_translation (lam h b c d e t : K) :
  branchRel lam h (b+5*h*t) (c+4*b*t+10*h*t^2)
    (e+2*d*t+3*c*t^2+4*b*t^3+5*h*t^4) =
  branchRel lam h b c e + 10*h*t*oddRel h b c d := by
  unfold branchRel oddRel
  grind

/-- The oddness relation reduces to the stated gcd identity; we verify the
cleared equality without division. -/
theorem odd_reduced (h g l v c d : K) (hh : 5*h=g*l^2) :
  oddRel h (g*l*v) c d =
    g^2*l^3*(l*d-3*v*c+4*g*v^3) := by
  unfold oddRel
  grind

/-- After H=gL^2/5 and B=gLV, each branch has a common g^2 L^4 factor. -/
theorem branch_reduced (lam h g l v c e : K) (hh : 5*h=g*l^2) :
  branchRel lam h (g*l*v) c e =
    g^2*l^4*(g*l^2*e-lam*c^2-(3-4*lam)*g*v^2*c-(4*lam-5)*g^2*v^4) := by
  unfold branchRel
  grind

theorem exceptional_factor (g v c : K) :
  2*c^2-5*g*v^2*c+3*g^2*v^4 = (c-g*v^2)*(2*c-3*g*v^2) := by grind
theorem branch_difference (g v c : K) :
  (2*c^2-5*g*v^2*c+3*g^2*v^4)-(c^2-g*v^2*c-g^2*v^4) =
    (c-2*g*v^2)^2 := by grind

/-- The coefficient of the highest fourth-degree term on a radical slice,
assuming 15 H C_2 = 4 B_1^2.  Multiplication by 9 clears the denominator. -/
theorem slice_leading (lam h b c : K) (hc : 15*h*c=4*b^2) :
  9*(25*lam*h^2*c^2+(15-20*lam)*h*b^2*c+(4*lam-5)*b^4) =
    (4*lam-9)*b^4 := by grind

/-- For g = k l^2 m^2, fixed-functional leading coefficients give the
primitive-square obstruction after completing the square. -/
theorem fixed_functional_square (k ld lu md mu : K) :
  ld^2*(9*k*md^2*lu^2+2*k*md*mu*ld*lu-k*mu^2*ld^2) -
    10*k*ld^2*md^2*lu^2 = -k*ld^2*(md*lu-mu*ld)^2 := by grind

/-- The normalized F13 fourth-power-sum relation factors exactly. -/
theorem F13_factor (a c : K) (h13 : (13:K)=0) :
  a^4+12*a^2*c+6*c^2 = 6*(c-8*a^2)*(c-3*a^2) := by grind

-- Elementary finite-field scalar checks in Fin 13 (standard numeral arithmetic).
def ppVal (a b c x : Fin 13) : Fin 13 := x^5+a*x^3+b*x^2+c*x

theorem exceptional_square_collision :
  ppVal 1 0 3 5 = ppVal 1 0 3 6 ∧ (5 : Fin 13) ≠ 6 := by decide

theorem five_nonsquare : ∀ a : Fin 13, a*a ≠ 5 := by decide
theorem minus_two_nonsquare : ∀ a : Fin 13, a*a ≠ -2 := by decide
theorem minus_five_over_two_square : (2 : Fin 13)*(2*2) = -5 := by decide

theorem branch_slice_factors_nonzero :
  (4*(1:Fin 13)-9) ≠ 0 ∧ (4*(2:Fin 13)-9) ≠ 0 := by decide

#print axioms odd_translation
#print axioms branch_translation
#print axioms odd_reduced
#print axioms branch_reduced
#print axioms exceptional_factor
#print axioms branch_difference
#print axioms slice_leading
#print axioms fixed_functional_square
#print axioms F13_factor
#print axioms exceptional_square_collision
#print axioms five_nonsquare
#print axioms minus_two_nonsquare
#print axioms minus_five_over_two_square
#print axioms branch_slice_factors_nonzero
end QuinticThirteen95
