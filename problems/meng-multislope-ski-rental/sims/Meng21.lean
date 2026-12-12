import Lean
open Lean.Grind Std
namespace Meng21
set_option linter.unusedSectionVars false
universe u
variable {R : Type u} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- All declarations use arbitrary linearly ordered fields, not just rational points.
private theorem sq (x : R) : 0 ≤ x*x := by
  have := OrderedRing.sq_nonneg (a := x)
  grind

-- The block-sum relation, cleared of the denominator, implies the exact identity.
theorem integrated_identity (l X A F I IT B G J JT E : R)
    (hF : F = l*X-A) (hJ : 2*J = X*X-2*I)
    (hJT : 2*JT = F*F-2*IT) (hE : E = X-A)
    (hI : 2*l*IT = 2*l*(l+1)*I - (l+1)*(A*A+B) + F*F-G) :
    2*l*JT = 2*l*(l+1)*J+2*l*E*E+
      l*(l-3)*((l-1)*X*X+2*X*E)+(l+1)*B+G := by grind

-- The two telescoping square identities, each one-term increment.
theorem square_increment (x y : R) :
    2*y*(y-x) = y*y-x*x+(y-x)*(y-x) ∧
    2*x*(y-x) = y*y-x*x-(y-x)*(y-x) := by grind

-- For lambda >= 3, the indefinite part becomes a sum of squares.
theorem above_three (l X E : R) (hl : 3 ≤ l) :
    0 ≤ 4*E*E+2*(l-3)*((l-1)*X*X+2*X*E) := by
  have h₁ := sq (2*E+(l-3)*X)
  have h₂ : 0 ≤ l-3 := by grind
  have h₃ : 0 ≤ l+1 := by grind
  have h₄ := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg h₂ h₃) (sq X)
  grind

-- Exact normalized equation, including the sign of the squared-gap term.
theorem normalized_drift (d z z' e r s : R)
    (hr : r = 2-d+e)
    (h : 2*r*r*z' = 2*(4-d)*z+2*e*e-d*(2-d+2*e)+2*s) :
    2*r*r*(z'-z) = 2*(1-z)*e*e - 2*(4-2*d)*z*e +
      2*(3*d-d*d)*z-d*(2-d+2*e)+2*s := by grind

-- Elementary complete-square bound for any z < 1 (cleared denominators).
-- This is the exact scalar envelope used in the sharper asymptotic theorem.
theorem drift_envelope (d z z' e r s : R)
    (hz : z < 1) (hr : r = 2-d+e)
    (h : 2*r*r*z' = 2*(4-d)*z+2*e*e-d*(2-d+2*e)+2*s) :
    4*(1-z)*(r*r*(z-z')+s) ≤
      2*(1-z)*d*(2-d) - 4*(1-z)*(3*d-d*d)*z +
        ((4-2*d)*z+d)*((4-2*d)*z+d) := by
  have he := normalized_drift d z z' e r s hr h
  have hq := sq (2*(1-z)*e-((4-2*d)*z+d))
  have hm := congrArg (fun x => 2*(1-z)*x) he
  grind

-- Original quantitative bottleneck: useful uniform estimate on [-eta,eta].
theorem bottleneck (d eta z z' e r s : R)
    (hd : d = eta*eta) (heta : 0 ≤ eta) (hsmall : 64*eta ≤ 1)
    (hzlo : -eta ≤ z) (hzhi : z ≤ eta) (helo : -1 ≤ e) (hehi : e ≤ 1)
    (hrlo : 1 ≤ r) (hrhi : r ≤ 3) (hs : 0 ≤ s) (hr : r = 2-d+e)
    (h : 2*r*r*z' = 2*(4-d)*z+2*e*e-d*(2-d+2*e)+2*s) :
    e*e + 2*s - 342*d ≤ 18*(z'-z) := by
  have hd0 : 0 ≤ d := by rw [hd]; exact sq eta
  have hη : eta ≤ 1 := by grind
  have hd1 : d ≤ eta := by
    have := OrderedRing.mul_le_mul_of_nonneg_left hη heta
    grind
  have hq1 : 0 ≤ e*e := sq e
  have hq2 : z*z ≤ d := by
    have h₁ : 0 ≤ eta-z := by grind
    have h₂ : 0 ≤ eta+z := by grind
    have := OrderedRing.mul_nonneg h₁ h₂
    grind
  have h3 : 3/4 ≤ (1-z : R) := by grind
  have h4 : 0 ≤ (1-z-3/4 : R) := by grind
  have h5 := OrderedRing.mul_nonneg h4 hq1
  have h6 : 0 ≤ (4-2*d : R) := by grind
  have h7 : (4-2*d : R) ≤ 4 := by grind
  have hcross : - (4-2*d)*z*e ≥ -e*e/4-16*d := by
    by_cases hz : 0 ≤ z*e
    · have h₁ := OrderedRing.mul_le_mul_of_nonneg_right h7 hz
      have h₂ := sq (e/2-4*z)
      grind
    · have h₁ : z*e ≤ 0 := by grind
      have h₂ := OrderedRing.mul_le_mul_of_nonpos_right h6 h₁
      grind
  have hcoef0 : 0 ≤ 3*d-d*d := by
    have h₁ : 0 ≤ (3-d : R) := by grind
    have := OrderedRing.mul_nonneg hd0 h₁
    grind
  have hcoef3 : 3*d-d*d ≤ 3*d := by
    have := sq d
    grind
  have hzlo' : -1/4 ≤ z := by grind
  have hzneg := OrderedRing.mul_le_mul_of_nonneg_left hzlo' hcoef0
  have hcoefneg := OrderedRing.mul_le_mul_of_nonpos_right hcoef3 (by grind : (-1/4 : R) ≤ 0)
  have hdterm := OrderedRing.mul_le_mul_of_nonneg_left (by grind : (2-d+2*e : R) ≤ 4) hd0
  have heq := normalized_drift d z z' e r s hr h
  have hcore : e*e/2+s-19*d ≤ r*r*(z'-z) := by grind
  have hr0 : 0 ≤ r := by grind
  have hr1 := OrderedRing.mul_le_mul_of_nonneg_left hrlo hr0
  have hr2 := OrderedRing.mul_le_mul_of_nonneg_left hrhi hr0
  have hrrlo : (1 : R) ≤ r*r := by grind
  have hrrhi : r*r ≤ (9 : R) := by grind
  have hnon : 0 ≤ e*e/2+s := by grind
  have hpos : 0 ≤ z'-z+19*d := by
    by_cases hn : 0 ≤ z'-z+19*d
    · exact hn
    · have hneg : z'-z+19*d < 0 := by grind
      have hmul := OrderedRing.mul_lt_mul_of_pos_left hneg (by grind : 0 < r*r)
      have hδ := OrderedRing.mul_le_mul_of_nonneg_right hrrlo (by grind : 0 ≤ 19*d)
      grind
  have hA := OrderedRing.mul_le_mul_of_nonneg_right hrrhi hpos
  have hB := OrderedRing.mul_le_mul_of_nonneg_right hrrlo (by grind : 0 ≤ 19*d)
  grind

-- AM-GM optimization in the band energy argument.
theorem band_optimization (a b L : R) : 4*b*(a*L-b) ≤ a*a*L*L := by
  have := sq (a*L-2*b)
  grind

-- Exact convolution coefficient recurrence, tending to 4/9.
theorem energy_coefficient (g b : R) (hg : 4*g = g+4) (hb : 4*b = b+1) :
    (4*b+g)/6 = 4/9 := by grind

#print axioms integrated_identity
#print axioms square_increment
#print axioms above_three
#print axioms normalized_drift
#print axioms drift_envelope
#print axioms bottleneck
#print axioms band_optimization
#print axioms energy_coefficient
end Meng21
