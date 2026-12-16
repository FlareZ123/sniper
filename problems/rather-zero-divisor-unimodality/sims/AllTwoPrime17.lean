import Std

/-! Sharp half-probability bound gates and finite exponent cutoff for
all two-prime-power zero-divisor independence polynomials. -/
namespace AllTwoPrime17

-- Exactly three marks: P1/P2=(b-k+2)/(k-1) >=1.
theorem threeMarked (M k b : Rat) (hm : 2*k <= M) (hb : b=M-3) :
    k-1 <= b-k+2 := by grind

-- Four or more marks and few unmarked points: P3/P2>=1.
theorem fewUnmarked (M k z b : Rat) (hm : 2*k <= M) (hk : 5 <= k)
    (hb : b <= k) (hzb : z+b=M) : 3*(b-k+3) <= (z-2)*(k-2) := by
  have hz : k <= z := by grind
  have hp := Rat.mul_le_mul_of_nonneg_right (show 3 <= z-2 by grind) (show 0 <= k-2 by grind)
  grind

-- In the remaining case, (P1/P2)(P3/P2)>=1/4, after clearing denominators.
theorem halfRatioProduct (z k b : Rat) (hz : 4 <= z) (hk : 5 <= k) (hb : k+1 <= b) :
    3*(z-1)*(k-1)*(b-k+3) <= 8*(z-2)*(k-2)*(b-k+2) := by
  have h1 : 2*(z-1)<=3*(z-2) := by grind
  have h2 : 3*(k-1)<=4*(k-2) := by grind
  have h3 : 3*(b-k+3)<=4*(b-k+2) := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 (show 0 <= 3*(k-1) by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 <= 3*(z-2) by grind)
  have h6 : 6*(z-1)*(k-1)<=12*(z-2)*(k-2) := by grind
  have h7 := Rat.mul_le_mul_of_nonneg_right h6 (show 0 <= 3*(b-k+3) by grind)
  have h8 := Rat.mul_le_mul_of_nonneg_left h3 (show 0 <= 12*(z-2)*(k-2) by
    have := Rat.mul_nonneg (show 0 <= 12*(z-2) by grind) (show 0 <= k-2 by grind)
    grind)
  grind

theorem productHalfProbability (p1 p2 p3 : Rat) (h1 : 0 <= p1) (_h2 : 0 <= p2)
    (h3 : 0 <= p3) (hs : p1+p2+p3<=1) (hp : p2*p2<=4*p1*p3) : p2 <= (1:Rat)/2 := by
  have hsq : 0 <= (p1-p3)*(p1-p3) := by
    by_cases h : 0 <= p1-p3
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= p3-p1 := by grind
      have := Rat.mul_nonneg h' h'
      grind
  have hsum : p2*p2 <= (p1+p3)*(p1+p3) := by grind
  by_cases hn : p2 <= (1:Rat)/2
  · exact hn
  · have hgap : 0 < p2-(p1+p3) := by grind
    have hpos : 0 < p2+(p1+p3) := by grind
    have hprod := Rat.mul_pos hgap hpos
    grind

-- Coarse branch count bound: min grid side m>=2 implies (m+1)^2<=2*C(2m,2).
theorem frontierCountScalar (m : Rat) (hm : 2 <= m) :
    (m+1)*(m+1) <= 2*m*(2*m-1) := by
  have := Rat.mul_nonneg (show 0 <= m-2 by grind) (show 0 <= 3*m+2 by grind)
  grind

-- R(R-1)/(k+1-R) <= R^2/k, when k>=R(R-1).
theorem singletonCurvature (R k : Rat) (hr : 0 <= R) (hk : R*(R-1)<=k) :
    k*R*(R-1)<=R*R*(k+1-R) := by
  have := Rat.mul_nonneg hr (show 0 <= k-R*(R-1) by grind)
  grind

theorem lowCoarseMargin : (4:Rat)/15+1/5 <= 10/21 := by grind

theorem highCoarseMargin : (1:Rat)/3+1/4 <= 3/4 := by grind

theorem divisorCountBound (a c : Rat) :
    (2*a+1)*(2*c+1)<=(a+c+1)*(a+c+1) := by
  by_cases h : 0 <= a-c
  · have := Rat.mul_nonneg h h
    grind
  · have h' : 0 <= c-a := by grind
    have := Rat.mul_nonneg h' h'
    grind

theorem growthRatio (m : Nat) (hm : 5 <= m) : 25*(m+1)^2 <= 36*m^2 := by
  have h1 : 5*(m+1)<=6*m := by omega
  have h2 := Nat.mul_le_mul h1 h1
  simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h2

theorem cutoffBase : 7776*47^2*25^46 <= (36:Nat)^46 := by decide

#print axioms threeMarked
#print axioms fewUnmarked
#print axioms halfRatioProduct
#print axioms productHalfProbability
#print axioms frontierCountScalar
#print axioms singletonCurvature
#print axioms lowCoarseMargin
#print axioms highCoarseMargin
#print axioms divisorCountBound
#print axioms growthRatio
#print axioms cutoffBase
end AllTwoPrime17
