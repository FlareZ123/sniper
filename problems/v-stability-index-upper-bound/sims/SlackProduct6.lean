import Std
namespace SlackProduct6

theorem triangleCoupling (d C D p r u v A chi T : Int)
    (hd : 0 < d) (hD : 0 < D) (hu : 0 ≤ u) (hr : 0 ≤ r+1)
    (hs : p*D ≤ (r+1)*C)
    (hcap : d*(A-chi) ≤ D*v-C*u)
    (hdrop : (r+1)*v-p*u < d*T) :
    (r+1)*(A-chi) < D*T := by
  have t1 := Int.mul_lt_mul_of_pos_left hdrop hD
  have t2 := Int.mul_le_mul_of_nonneg_right hs hu
  have t3 := Int.mul_le_mul_of_nonneg_left hcap hr
  have t : d*((r+1)*(A-chi)) < d*(D*T) := by grind
  by_cases h : (r+1)*(A-chi) < D*T
  · exact h
  · have hn := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt h) (Int.le_of_lt hd)
    omega

theorem coupledBudget (m Q D r B h chi eps E : Int)
    (hm : 1 ≤ m) (hr : 0 < r+1) (hB : 0 ≤ B)
    (hQ : Q-eps ≤ D) (hQ' : r+1 < Q-eps)
    (hb : h+chi ≤ 2*m+E-r-eps)
    (hcap : (r+1)*(D-2*m-1-h-B-chi) < D*(r-2*m-B+1)) :
    2*m*(Q-eps) < (r+1)*(4*m+1+E-r-eps) := by
  have t1 := Int.mul_le_mul_of_nonneg_right hQ (show 0 ≤ 2*m+B by omega)
  have t2 := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ r+1 by omega)
  have t3 := Int.mul_le_mul_of_nonneg_right (show r+1 ≤ Q-eps by omega) hB
  grind

theorem universalSquare (m Q r E eps : Int)
    (hm : 1 ≤ m) (he : 0 ≤ eps) (hE : eps ≤ E)
    (hb : 2*m*(Q-eps) < (r+1)*(4*m+1+E-r-eps)) :
    8*m*(Q-eps) < (4*m+2+E-eps)^2 ∧
    8*m*Q < (4*m+2+E)^2 := by
  have hsq : 0 ≤ (2*r-4*m-E+eps)*(2*r-4*m-E+eps) := by
    by_cases h : 0 ≤ 2*r-4*m-E+eps
    · exact Int.mul_nonneg h h
    · have hp : 0 ≤ -(2*r-4*m-E+eps) := by omega
      have h' := Int.mul_nonneg hp hp
      grind
  have hdiff : 0 ≤ eps*(4+2*E-eps) := Int.mul_nonneg he (by omega)
  constructor <;> grind

theorem singleDimension (m Q z : Int) (hm : 1 ≤ m) (hz : 0 ≤ z)
    (hq : 4*m+3+z ≤ Q) (h : 8*m*Q < (4*m+2+z)^2) :
    4*m-1 ≤ z := by
  by_cases hbad : 4*m-1 ≤ z
  · exact hbad
  · have t1 := Int.mul_le_mul_of_nonneg_left hq (show 0 ≤ 8*m by omega)
    have t2 := Int.mul_le_mul_of_nonneg_left (show z+2 ≤ 4*m by omega) (show 0 ≤ z+2 by omega)
    have t3 := Int.mul_le_mul_of_nonneg_right (show z+2 ≤ 4*m by omega) (show 0 ≤ 4*m by omega)
    grind

theorem adjacentProduct (p q r s u v : Int)
    (hp : 2 ≤ p) (hq : 2 ≤ q) (hr : 2 ≤ r) (hs : 2 ≤ s)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h1 : r*v < (p-1)*u) (h2 : s*u < (q-1)*v) :
    r*s < (p-1)*(q-1) := by
  have hu' : 0 < u := by
    by_cases h : 0 < u
    · exact h
    · have h0 : u=0 := by omega
      subst u
      have h3 := Int.mul_nonneg (show 0 ≤ r by omega) hv
      grind
  have hv' : 0 < v := by
    by_cases h : 0 < v
    · exact h
    · have h0 : v=0 := by omega
      subst v
      have h3 := Int.mul_nonneg (show 0 ≤ s by omega) hu
      grind
  have t1 := Int.mul_lt_mul_of_pos_left h1 (show 0 < q-1 by omega)
  -- use positive multiplier r explicitly, then cancel u
  have t3 := Int.mul_lt_mul_of_pos_left h2 (show 0 < r by omega)
  have t : (r*s)*u < ((p-1)*(q-1))*u := by grind
  by_cases h : r*s < (p-1)*(q-1)
  · exact h
  · have t4 := Int.mul_le_mul_of_nonneg_right (Int.le_of_not_gt h) hu
    omega

-- Exact arithmetic at the base of the dimension >=21 mixed-strip argument.
theorem baseDerivativeLeft : 289*324*10 < 2*606*776 := by decide
theorem baseDerivativeRight : 289*325*10 > 2*605*775 := by decide
theorem basePositive : (4225 : Nat)*303^17 < 64*388^17 := by decide
theorem growthComparison : (400 : Nat)*93 < 110*361 := by decide

#print axioms triangleCoupling
#print axioms coupledBudget
#print axioms universalSquare
#print axioms singleDimension
#print axioms adjacentProduct
#print axioms baseDerivativeLeft
#print axioms baseDerivativeRight
#print axioms basePositive
#print axioms growthComparison
end SlackProduct6
