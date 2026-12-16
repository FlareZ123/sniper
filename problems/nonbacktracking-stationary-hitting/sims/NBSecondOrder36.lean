import Std
namespace NBSecondOrder36
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have h' : 0 <= -x := by grind
    have h'' := Rat.mul_nonneg h' h'
    grind

-- Completion of the weighted off-diagonal row energy, with no radicals.
-- q is the weighted row sum, b the chosen-coordinate weight, h its entry,
-- k the squared weight of that row's other coordinates (excluding itself).
theorem row_square (h q b k : Rat) :
    (h*h*k+(q-b*h)*(q-b*h))*(k+b*b)-q*q*k =
      ((k+b*b)*h-b*q)*((k+b*b)*h-b*q) := by grind

theorem row_minimum (h q b k L : Rat)
    (hk : 0 < k) (hL : L*k >= h*h*k+(q-b*h)*(q-b*h)) :
    L*(k+b*b) >= q*q := by
  have hpos : 0 <= k+b*b := by have := sq_nonneg b; grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hL hpos
  have h2 := row_square h q b k
  have h3 := sq_nonneg ((k+b*b)*h-b*q)
  have h4 : q*q*k <= (L*(k+b*b))*k := by grind
  exact Rat.le_of_mul_le_mul_right h4 hk

-- Exact loss identity and useful bounds for the baseline star row sum.
theorem baseline_identity (s t ell loss : Rat)
    (he : ell*(1-s*t)=s+t-2*s*t) (hl : loss=s+t-ell) :
    (t-loss)*(1-s*t)=t*(1-s)*(1-s) := by grind

theorem baseline_lower (s t ell loss : Rat)
    (hs : 0 <= s) (ht : 0 <= t) (hst : 0 < 1-s*t)
    (h2s : 2*s <= 1) (he : ell*(1-s*t)=s+t-2*s*t)
    (hl : loss=s+t-ell) : t*(1-2*s) <= t-loss := by
  have h := baseline_identity s t ell loss he hl
  have h1 := Rat.mul_nonneg ht (sq_nonneg s)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg ht (Rat.mul_nonneg hs ht)) (by grind : 0 <= 1-2*s)
  have h3 : (t-loss)*(1-s*t)-t*(1-2*s)*(1-s*t) = t*s*s+t*s*t*(1-2*s) := by grind
  have h4 : (t*(1-2*s))*(1-s*t) <= (t-loss)*(1-s*t) := by grind
  exact Rat.le_of_mul_le_mul_right h4 hst

-- Residual H=P-P0: diag^2 + offdiag <= F+Q; the scalar diag loss.
theorem diagonal_bound (eta loss : Rat) (hEta : 0 <= eta) (hL : 0 <= loss) :
    (eta-loss)*(eta-loss) <= eta*eta+loss*loss := by
  have := Rat.mul_nonneg hEta hL
  grind

theorem offdiagonal_bound (eta loss : Rat) (hEta : 0 <= eta) (hL : 0 <= loss) :
    eta*eta-(eta-loss)*(eta-loss) <= 2*eta*loss := by
  have := sq_nonneg loss
  grind

-- Unselected residual pairs are lost twice, selected-star pairs once.
-- This arithmetic is pointwise; simplicity and the distinct-parent property
-- establish the allowed multiplicities in the manuscript.
theorem pair_charge (h : Rat) (i j : Nat) (hi : i <= 1) (hj : j <= 1)
    (hpair : i+j <= 1) : (i+j=0 ∨ i+j=1) := by omega

theorem weighted_penalty (s u a : Rat) (hs : 0 <= s) :
    s*(u-a)*(u-a) >= s*u*u-2*s*u*a := by
  have := Rat.mul_nonneg hs (sq_nonneg a)
  grind

theorem asymmetry (s t eta : Rat) :
    2*t*eta-(s+t)*eta*eta = (t-s)*eta+(s+t)*eta*(1-eta) := by grind

-- The degree-deficit loss relative to z/(1+z) is compensated to O(zL).
theorem degree_deficit (x z q : Rat)
    (hx : 0 <= x) (hz : x <= z) (hq : q*(1+x)*(1+z)=z-x) :
    (z-x)-q <= 2*z*(z-x) := by
  have hp : 0 < (1+x)*(1+z) := Rat.mul_pos (by grind) (by grind)
  have h1 := Rat.mul_nonneg (by grind : 0 <= z-x) (by grind : 0 <= x)
  have h2 := Rat.mul_nonneg (by grind : 0 <= z-x) (by grind : 0 <= z)
  have h3 := Rat.mul_nonneg (by grind : 0 <= z-x) (Rat.mul_nonneg (by grind : 0 <= x) (by grind : 0 <= z))
  have h4 : 0 <= 2*z*(1+x)*(1+z)-(x+z+x*z) := by
    have h5 := Rat.mul_nonneg (by grind : 0 <= z) (by grind : 0 <= z-x)
    have h6 := Rat.mul_nonneg (by grind : 0 <= z) (by grind : 0 <= z)
    have h7 := Rat.mul_nonneg (by grind : 0 <= x) h6
    have h8 := Rat.mul_nonneg (by grind : 0 <= z) hx
    grind
  have h5 := Rat.mul_nonneg (by grind : 0 <= z-x) h4
  have h6 : ((z-x)-q)*((1+x)*(1+z)) <= (2*z*(z-x))*((1+x)*(1+z)) := by grind
  exact Rat.le_of_mul_le_mul_right h6 hp

-- Eliminate F-S2 and the degree deficit using the first-stage bound.
theorem near_optimal (N F S L U : Rat)
    (hS : S <= F) (hF : F <= N) (hD : N <= (F+S)/2+8*U)
    (hL : L <= 10*U) : N-F <= 8*U ∧ F-S <= 16*U ∧ L <= 10*U := by grind

theorem variance_compensation (p q c X : Rat)
    (hc : 0 < c) (h : p*p+c*q*q <= X) :
    c*(p+q)*(p+q) <= (c+1)*X := by
  have h0 := Rat.mul_le_mul_of_nonneg_left h (by grind : 0 <= c+1)
  have h1 := sq_nonneg (p-c*q)
  grind

-- Final constants: z=1/D <= 1/10; X+Lambda V <= nz+105 nz^3.
theorem final_constant (z : Rat) (hz : 0 <= z) (hz10 : z <= 1/10) :
    (1+8*z*z)*(1+105*z*z) <= 1+122*z*z := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hz10 hz
  have h2 := Rat.mul_le_mul_of_nonneg_right hz10 (by grind : 0 <= (1/10 : Rat))
  have h3 : z*z <= 1/100 := by grind
  have h4 := Rat.mul_nonneg (sq_nonneg z) (by grind : 0 <= 9-840*z*z)
  grind

#print axioms row_square
#print axioms row_minimum
#print axioms baseline_identity
#print axioms baseline_lower
#print axioms diagonal_bound
#print axioms offdiagonal_bound
#print axioms pair_charge
#print axioms weighted_penalty
#print axioms asymmetry
#print axioms degree_deficit
#print axioms near_optimal
#print axioms variance_compensation
#print axioms final_constant
end NBSecondOrder36
