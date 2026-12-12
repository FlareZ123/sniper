import Std

/-! Scalar certificates for signed binomial deletion curvature, universal
index gates, and all four-prime-factor zero-divisor graphs. No axioms beyond
Lean's standard foundations; the subset counting/graph identification is prose. -/
namespace SignedCurvature17

-- Unshifted: choose k+1, delete one/two uniformly.
theorem unshiftedDeletion (k p0 p1 p2 g0 g1 g2 : Rat)
    (h0 : k*(k+1)*g0 = k*(k+1)*p0+2*k*p1+2*p2)
    (h1 : (k+1)*g1=(k+1)*p0+p1) (h2 : g2=p0) :
    k*(k+1)*(g0+g2-2*g1)=2*p2 := by grind

-- All required blocks hit; r is the number hit once, s the number hit twice.
-- This is the numerator for the b=0 forbidden-elements case of the block identity.
theorem blockDeletionZero (k r s : Rat) :
    (k+1-r)*(k-r)-2*s+k*(k+1)-2*k*(k+1-r)=r*(r-1)-2*s := by grind

theorem blockDeletionOne (k r : Rat) : 2*(k-r)-2*k = -2*r := by grind

theorem blockDeletionTwo : (2:Rat)=2 := rfl

-- General r specified required positions rather than blocks, and exactly j forbidden.
theorem requiredPositionCurvature (k r : Rat) :
    (k+1-r)*(k-r)+k*(k+1)-2*k*(k+1-r)=r*(r-1) := by grind

-- From f_-+f_+-2f <=2 lambda/k and f>=1, use AM-GM and scaling.
theorem normalizedProduct (k f fm fp L : Rat)
    (hk : 0 < k) (hf : 1 <= f) (hm : 0 <= fm) (hp : 0 <= fp)
    (hcurv : k*(fm+fp-2*f) <= 2*L) (hL : 0 <= L) :
    k*k*fm*fp <= (k+L)*(k+L)*f*f := by
  have h1 : 0 <= fm+fp := by grind
  have h2 : 0 <= (k+L)*f := Rat.mul_nonneg (by grind) (by grind)
  have h3 := Rat.mul_nonneg hL (show 0 <= f-1 by grind)
  have hb : k*(fm+fp) <= 2*(k+L)*f := by grind
  have h4 : 0 <= k*(fm+fp) := Rat.mul_nonneg (by grind) h1
  have hs := Rat.mul_le_mul_of_nonneg_right hb h4
  have ht := Rat.mul_le_mul_of_nonneg_left hb (show 0 <= 2*(k+L)*f by grind)
  have hsq : 0 <= (fm-fp)*(fm-fp) := by
    by_cases h : 0 <= fm-fp
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= fp-fm := by grind
      have := Rat.mul_nonneg h' h'
      grind
  have hkk := Rat.mul_nonneg (show 0 <= k by grind) (show 0 <= k by grind)
  have hss := Rat.mul_nonneg hkk hsq
  grind

-- Division-free binomial margins with lambda at the worst low-half index.
theorem squareMargin (k : Rat) (hk : 6 <= k) :
    (21*k+10)*(21*k+10) < 441*k*(k+1) := by grind

theorem repeatedMargin (k : Rat) (hk : 11 <= k) :
    (35*k+16)*(35*k+16) < 1225*k*(k+1) := by grind

theorem freeMargin (k : Rat) (hk : 27 <= k) :
    (35*k+17)*(35*k+17) < 1225*k*(k+1) := by grind

theorem highMargin (k : Rat) (hk : 2 <= k) :
    (4*k+3)*(4*k+3) < 16*k*(k+2) := by grind

theorem highBinomialRatio (k h : Rat) (hh : h <= k+1) :
    h*(k+2) <= (h+1)*(k+1) := by grind

-- The first graph-specific bound uses c >= p+q-3, p+q >=9.
theorem squareMassLarge (p q c : Rat) (_hp : 2 <= p) (hq : 5 <= q)
    (hc : p+q-3 <= c) (hs : 9 <= p+q) :
    3*(2*c+p+q-2) <= c*(p+q)+q*(q-1)+1 := by
  have h1 := Rat.mul_nonneg (show 0 <= c by grind) (show 0 <= p+q-9 by grind)
  have h2 := Rat.mul_nonneg (show 0 <= q by grind) (show 0 <= q-2 by grind)
  grind

theorem squareMassSmall :
    3*(2*(4:Rat)+2+5-2)<=4*(2+5)+5*(5-1)+1 ∧
    3*(2*(8:Rat)+3+5-2)<=8*(3+5)+5*(5-1)+1 := by constructor <;> grind

-- Degree comparison for the two exceptional clique branches.
theorem squareDegreeOne (p q : Rat) (hp : 2 <= p) (hq : p <= q) :
    p*(p-1)*q+1 <= (p-1)*(q-1)*(p+q)+q*(q-1)+1 := by
  have h1 := Rat.mul_nonneg (show 0 <= q-1 by grind) (show 0 <= q-1 by grind)
  have h2 := Rat.mul_nonneg (show 0 <= p by grind) (show 0 <= q*(q-1)-(p-1) by grind)
  grind

theorem squareDegreeTwo (p q : Rat) (hp : 2 <= p) (hq : 2 <= q) :
    q*(q-1)*p+1 <= (p-1)*(q-1)*(p+q)+q*(q-1)+1 := by
  have h1 := Rat.mul_nonneg (show 0 <= p-1 by grind) (show 0 <= q-1 by grind)
  have h2 := Rat.mul_nonneg (show 0 <= p by grind) h1
  grind

-- Distinct primes give p(q+r-1)>=14. Check the three p ranges.
theorem repeatedMassTwo (q r : Rat) (hq : 3 <= q) (hr : 5 <= r) :
    14 <= 2*(q+r-1) := by grind

theorem repeatedMassThree (q r : Rat) (hq : 2 <= q) (hr : 5 <= r) :
    14 <= 3*(q+r-1) := by grind

theorem repeatedMassLarge (p q r : Rat) (hp : 5 <= p) (hq : 2 <= q) (hr : 3 <= r) :
    14 <= p*(q+r-1) := by
  have := Rat.mul_nonneg (show 0 <= p-5 by grind) (show 0 <= q+r-1 by grind)
  grind

theorem coarseInduction (T K : Rat) (hT : 2 <= T) (hK : 2 <= K) :
    (9:Rat)/4*T*K*K >= (K-1)*(4*T-6) := by
  have h1 := Rat.mul_nonneg (show 0 <= K-2 by grind) (show 0 <= K-2 by grind)
  have h2 : 4*(K-1)<=K*K := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 <= T by grind)
  have h4 := Rat.mul_nonneg (show 0 <= T by grind) (show 0 <= K*K by
    exact Rat.mul_nonneg (by grind) (by grind))
  grind

theorem coarseEarly (T K : Rat) (hT : 2 <= T) (hK : 2 <= K) :
    (9:Rat)/4*T*K*K > 2*(T-2)*(K*K-1) := by
  have h1 := Rat.mul_nonneg (show 0 <= T-2 by grind) (show 0 <= K*K by
    exact Rat.mul_nonneg (by grind) (by grind))
  have h2 := Rat.mul_le_mul_of_nonneg_left hK (show 0 <= K by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_left (show 4 <= K*K by grind) (show 0 <= T by grind)
  grind

-- Edge-extension ratio comparison cross multiplied by N.
theorem earlyRatioIdentity (N E k : Rat) :
    (k+1)*(N*(N-k+1)-4*E*(k-1))-k*N*(N-k)=N*(N+1)-4*E*(k*k-1) := by grind

#print axioms unshiftedDeletion
#print axioms blockDeletionZero
#print axioms blockDeletionOne
#print axioms blockDeletionTwo
#print axioms requiredPositionCurvature
#print axioms normalizedProduct
#print axioms squareMargin
#print axioms repeatedMargin
#print axioms freeMargin
#print axioms highMargin
#print axioms highBinomialRatio
#print axioms squareMassLarge
#print axioms squareMassSmall
#print axioms squareDegreeOne
#print axioms squareDegreeTwo
#print axioms repeatedMassTwo
#print axioms repeatedMassThree
#print axioms repeatedMassLarge
#print axioms coarseInduction
#print axioms coarseEarly
#print axioms earlyRatioIdentity
end SignedCurvature17
