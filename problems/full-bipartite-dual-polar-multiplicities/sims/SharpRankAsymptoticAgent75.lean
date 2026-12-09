import Std

/- Arithmetic core for the two-mode rank asymptotic. The complex Banach-algebra
   residue proof and analytic product convergence are in the manuscript. -/
namespace SharpRankAsymptoticAgent75

-- Numerator simplification in the first positive-pole coefficient.
theorem firstPole (a Q s : Rat) :
    (a+Q)*(a+Q) - (Q*Q+a*Q*s+a*a) = a*Q*(2-s) := by
  grind

-- Cross-multiplied uniform upper bounds on residue-factor norms.
theorem u_first (a x : Rat) (ha : a ≤ 1/2) (hx : x ≤ 1/2) :
    a+x ≤ 2*(1-x) := by grind

theorem u_tail (a x : Rat) (ha : a ≤ 1/2) (hx : x ≤ 1/4) :
    a+x ≤ 1-x := by grind

theorem v_tail (a x : Rat) (ha0 : 0 ≤ a) (ha : a ≤ 1/2)
    (hx0 : 0 ≤ x) (hx : x ≤ 1/4) :
    a*(1+x)*(1+x) ≤ (1-x)*(1+a*x) := by
  have h1 : (1+a)*x ≤ (3/2)*x :=
    Rat.mul_le_mul_of_nonneg_right (by grind) hx0
  have h2 : (3/2)*x ≤ 3/8 := by
    have := Rat.mul_le_mul_of_nonneg_left hx (by grind : (0:Rat) ≤ 3/2)
    grind
  have h3 : x*x ≤ (1/4)*x := Rat.mul_le_mul_of_nonneg_right hx hx0
  have h4 : (1/4)*x ≤ 1/16 := by
    have := Rat.mul_le_mul_of_nonneg_left hx (by grind : (0:Rat) ≤ 1/4)
    grind
  have h5 : 0 ≤ x*x := Rat.mul_nonneg hx0 hx0
  have h6 : (2*a)*(x*x) ≤ 1*(x*x) :=
    Rat.mul_le_mul_of_nonneg_right (by grind) h5
  grind

theorem v_first_aux (x : Rat) (hx0 : 0 ≤ x) (hx : x ≤ 1/2) :
    (1+x)*(1+x) ≤ (9/5)*(1-x)*(2+x) := by
  have h1 : x*x ≤ (1/2)*x := Rat.mul_le_mul_of_nonneg_right hx hx0
  have h2 : (1/2)*x ≤ 1/4 := by
    have := Rat.mul_le_mul_of_nonneg_left hx (by grind : (0:Rat) ≤ 1/2)
    grind
  grind

-- The denominator of v is positive and the ratio is <= 9/5.
theorem v_first (a x : Rat) (ha0 : 0 ≤ a) (ha : a ≤ 1/2)
    (hx0 : 0 ≤ x) (hx : x ≤ 1/2) :
    a*(1+x)*(1+x) ≤ (9/5)*(1-x)*(1+a*x) := by
  have h := v_first_aux x hx0 hx
  have h1 := Rat.mul_le_mul_of_nonneg_left h ha0
  have h2 : a*(2+x) ≤ 1+a*x := by grind
  have hp : 0 ≤ (9/5)*(1-x) := Rat.mul_nonneg (by grind) (by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 hp
  grind

-- Uniform norm of the negative pole: denominator dominates numerator.
theorem negativeNormFactor (a b x : Rat) (hab : a*b = 1)
    (h : 2 ≤ a+b) (hx : 0 ≤ x) :
    (1+x)*(1+x) ≤ (1+a*x)*(1+b*x) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right h hx
  have h2 : (1+a*x)*(1+b*x) = 1+(a+b)*x+(a*b)*(x*x) := by grind
  rw [h2, hab]
  grind

-- Tail ratio estimates used in the parity sign analysis.
theorem geometricTailRatio (x : Rat) (hx0 : 0 ≤ x) (hx : x ≤ 1/2) :
    2*x*x + x*x*x < 1 := by
  have h1 : x*x ≤ (1/2)*x := Rat.mul_le_mul_of_nonneg_right hx hx0
  have h2 : (1/2)*x ≤ 1/4 := by
    have := Rat.mul_le_mul_of_nonneg_left hx (by grind : (0:Rat) ≤ 1/2)
    grind
  have h3 : (x*x)*x ≤ (1/4)*x := Rat.mul_le_mul_of_nonneg_right (by grind) hx0
  have h4 : (1/4)*x ≤ 1/8 := by
    have := Rat.mul_le_mul_of_nonneg_left hx (by grind : (0:Rat) ≤ 1/4)
    grind
  grind

theorem evenTailRatio (x : Rat) (hx0 : 0 ≤ x) (hx : x ≤ 1/3) :
    2*x + x*x < 1 := by
  have h1 : x*x ≤ (1/3)*x := Rat.mul_le_mul_of_nonneg_right hx hx0
  have h2 : (1/3)*x ≤ 1/9 := by
    have := Rat.mul_le_mul_of_nonneg_left hx (by grind : (0:Rat) ≤ 1/3)
    grind
  grind

-- Exact exceptional signs, and uniform remainder constants.
theorem exceptional_23 : (1-2*(2/3:Rat)+4/27) + (2/3)*(2/3-2*(4/27)) > 0 := by grind

theorem exceptional_22 : (4*(1/3:Rat)-1-1/21) + (4/21-1/3-1/315)
    > (2/7)*(1/9)*(49/48) := by grind

theorem prefactorBound : (45/7:Rat)*(64/49) < 9 := by grind

theorem uniformConstants : (8:Rat)+2*8+3*2*2 ≤ 36 ∧ 8+3*(9/5)*2 < 19 := by constructor <;> grind

#print axioms firstPole
#print axioms u_first
#print axioms u_tail
#print axioms v_tail
#print axioms v_first_aux
#print axioms v_first
#print axioms negativeNormFactor
#print axioms geometricTailRatio
#print axioms evenTailRatio
#print axioms exceptional_23
#print axioms exceptional_22
#print axioms prefactorBound
#print axioms uniformConstants

end SharpRankAsymptoticAgent75
