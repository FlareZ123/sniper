import Std
import Lean

namespace HuangMoments111
open Lean.Grind

/-- The probability of another marked item in a uniform m-subset,
    given one specified item is included. This is the cross-multiplied
    correction to the unconditional inclusion probability. -/
theorem inclusion_correction {F : Type} [Field F] (a c m : F)
    (h : c * (m-1) = a*m-1) :
    (c-a)*(m-1) = -(1-a) := by grind

/-- Covariance expansion for differences of nested indicators A_i-B_i.
    e=1 in the overlapping-prefix case and e=0 otherwise.  d_i,d_j,d_n
    encode reciprocal population-size corrections. The assumptions are
    the joint-probability identities, not an independence assumption. -/
theorem covariance_expansion {F : Type} [CommRing F]
    (a_i a_j b e d_i d_j d_n aa ab ba bb : F)
    (haa : aa = a_j*(a_i-e*(1-a_i)*d_i))
    (hab : ab = b*(a_i-e*(1-a_i)*d_i))
    (hba : ba = b*(a_j-(1-a_j)*d_j))
    (hbb : bb = b*(b-(1-b)*d_n)) :
    aa-ab-ba+bb-(a_i-b)*(a_j-b) =
      -e*(a_j-b)*(1-a_i)*d_i + b*(1-a_j)*d_j - b*(1-b)*d_n := by grind

/-- Exact reciprocal telescoping identities over an arbitrary field. -/
theorem beta_tail2 {F : Type} [Field F] (n : F)
    (h0 : n ≠ 0) (h1 : n+1 ≠ 0) (h2 : n+2 ≠ 0) :
    2*n⁻¹*(n+1)⁻¹*(n+2)⁻¹ = n⁻¹*(n+1)⁻¹-(n+1)⁻¹*(n+2)⁻¹ := by
  have a := Field.mul_inv_cancel h0
  have b := Field.mul_inv_cancel h1
  have c := Field.mul_inv_cancel h2
  grind

theorem beta_tail3 {F : Type} [Field F] (n : F)
    (hm : n-1 ≠ 0) (h0 : n ≠ 0) (h1 : n+1 ≠ 0) (h2 : n+2 ≠ 0) :
    3*(n-1)⁻¹*n⁻¹*(n+1)⁻¹*(n+2)⁻¹ =
       (n-1)⁻¹*n⁻¹*(n+1)⁻¹-n⁻¹*(n+1)⁻¹*(n+2)⁻¹ := by
  have a := Field.mul_inv_cancel hm
  have b := Field.mul_inv_cancel h0
  have c := Field.mul_inv_cancel h1
  have d := Field.mul_inv_cancel h2
  grind

theorem integrated_pair_coefficient {F : Type} [CommRing F] (k : F) :
    2*k*k - k*(k-1) = k*(k+1) := by grind

theorem integrated_pair_correction {F : Type} [CommRing F] (k : F) :
    -3*k*(k-1)*(k-1)+2*k*(k-1)*(k-2) = -k*(k-1)*(k+1) := by grind

/-- Evaluation of both primitive expressions at t=1/2, in terms of
    the formal logarithm d=log 2. -/
theorem variance_boundary {F : Type} [CommRing F] (d : F) :
    16*d-8-2*d*d = 4*(1-d)*d + 4*(d-1) + 8*d-4 + 2*d*d := by grind

/-- The two conditional-variance integrals after evaluating their
    endpoints sum to 5/16. Multiplication by 64 clears fractions.
    The terms d and d^2 cancel identically. -/
theorem integrated_variance {F : Type} [CommRing F] (d : F) :
    (-8+40*d-8*d*d)+(28-40*d+8*d*d) = 20 := by grind

#print axioms inclusion_correction
#print axioms covariance_expansion
#print axioms beta_tail2
#print axioms beta_tail3
#print axioms integrated_pair_coefficient
#print axioms integrated_pair_correction
#print axioms variance_boundary
#print axioms integrated_variance
end HuangMoments111
