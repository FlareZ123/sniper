import Lean
namespace NearHalf31Agent14
set_option maxHeartbeats 1500000

-- The endpoint polynomial for the full-affine-prime-coset extraction.
theorem extractionPolynomial (p : Rat) (hp : 31 <= p) :
    0 < p*p*p-30*p*p-27*p-9 := by
  let t := p-31
  have ht : 0 <= t := by dsimp [t]; grind
  have ht2 := Rat.mul_nonneg ht ht
  have ht3 := Rat.mul_nonneg ht2 ht
  have e : p*p*p-30*p*p-27*p-9 = t*t*t+63*t*t+996*t+115 := by dsimp [t]; grind
  grind

-- For p=t^2, (p+3)*sqrt(p)>6p+3. This is the ordered-field
-- inequality used in the normalized extraction deficit.
theorem extractionRoot (p t : Rat) (hp : 31 <= p) (ht : 0 < t)
    (ht2 : t*t=p) : (6*p+3) < (p+3)*t := by
  have h := extractionPolynomial p hp
  have e : ((p+3)*t)*((p+3)*t)-(6*p+3)*(6*p+3) = p*p*p-30*p*p-27*p-9 := by
    have e1 : ((p+3)*t)*((p+3)*t)=(p+3)*(p+3)*(t*t) := by grind
    rw [e1,ht2]; grind
  by_cases hn : (6*p+3) < (p+3)*t
  · exact hn
  · have hn' : (p+3)*t <= 6*p+3 := by grind
    have hp0 : 0 <= (p+3)*t := Rat.mul_nonneg (by grind) (by grind)
    have hq0 : 0 <= 6*p+3 := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hn' hp0
    have h2 := Rat.mul_le_mul_of_nonneg_left hn' hq0
    grind

-- Bound the coset cap n=floor(sqrt(4*l-5)) uniformly.
theorem primeCap (l n : Int) (hl : l=31 ∨ l=37 ∨ 41<=l) (hn : 0<=n)
    (hs : n*n<=4*l-5) : 31*n<=10*l := by
  rcases hl with rfl | rfl | h
  · by_cases hc : 31*n<=310
    · exact hc
    · have hn' : 11<=n := by omega
      have h1 := Int.mul_le_mul_of_nonneg_right hn' hn
      have h2 := Int.mul_le_mul_of_nonneg_left hn' (show 0<=11 by omega)
      omega
  · by_cases hc : 31*n<=370
    · exact hc
    · have hn' : 12<=n := by omega
      have h1 := Int.mul_le_mul_of_nonneg_right hn' hn
      have h2 := Int.mul_le_mul_of_nonneg_left hn' (show 0<=12 by omega)
      omega
  · by_cases hc : 31*n<=10*l
    · exact hc
    · have hc' : 10*l+1<=31*n := by omega
      have h1 := Int.mul_le_mul_of_nonneg_right hc' (show 0<=10*l+1 by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left hc' (show 0<=31*n by omega)
      have h3 := Int.mul_le_mul_of_nonneg_right h (show 0<=l by omega)
      have e1 : (31*n)*(31*n)=961*(n*n) := by grind
      have e2 : (10*l+1)*(10*l+1)=100*(l*l)+20*l+1 := by grind
      have hh : (10*l+1)*(10*l+1)<=(31*n)*(31*n) := by omega
      rw [e1,e2] at hh
      omega

-- A full coset at cost <=m/4 leaves c>0.57m nonzero terms. Their
-- projected-layer lower bound strictly exceeds the BGGH target.
theorem quarterBudget (m c h : Rat) (hm : 0<m) (hc : 57*m<=100*c)
    (hh : 31<=h) : 10*(m*m+2*m+4)<31*c*c+20*h*c+40*h := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hc (show 0<=57*m by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hc (show 0<=100*c by grind)
  have hs : (57*m)*(57*m)<=(100*c)*(100*c) := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hh (show 0<=c by grind)
  have h4 := Rat.mul_pos hm hm
  grind

-- All k sign representatives in at most three consecutive runs:
-- the integer restricted-sum interval length is at least k^2/12+1/4.
theorem properRun (k M h : Int) (hk : 31<=k) (hM : M=k*k+k+1)
    (hh : 31*h<=M) : 12*h<k*k+3 := by
  have h1 := Int.mul_le_mul_of_nonneg_right hk (show 0<=k by omega)
  omega

-- Core arithmetic of the finite augmented lift count. It is legitimate
-- to use only B0 origin lifts even when the actual origin support is larger.
theorem augmentedLiftCount (B Z Y D : Int) (hB : 0<=B) (hY : 0<=Y)
    (hYZ : Y<=Z) (hD : 0<=D) :
    B*Z+D*Y = B*(Z-Y)+(B+D)*Y ∧ 0<=B*Z+D*Y := by
  have hZ : 0<=Z := by omega
  have h1 := Int.mul_nonneg hB hZ
  have h2 := Int.mul_nonneg hD hY
  constructor <;> grind

#print axioms extractionPolynomial
#print axioms extractionRoot
#print axioms primeCap
#print axioms quarterBudget
#print axioms properRun
#print axioms augmentedLiftCount
end NearHalf31Agent14
