import Std
namespace ZigzagRadix12

-- The central-factorial difference from the sinh(arcsin x) ODE.
theorem centralFactor (y m : Int) :
    y*y + (2*m-1)*(2*m-1) - (2*m)*(2*m-1) = y*y-(2*m-1) := by grind

-- Ratio (1-eps)/(1+eps)^2 >= 1-3 eps, eps=p/q.
theorem ratioSlack (p q : Int) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    (q-p)*q*q ≥ (q-3*p)*(q+p)*(q+p) := by
  have h1 : 0 ≤ p*p := Int.mul_nonneg hp hp
  have h2 : 0 ≤ (p*p)*(5*q+3*p) := Int.mul_nonneg h1 (by omega)
  grind

-- The sign change follows from cross-multiplied adjacent log-concavity.
theorem signStep (a b c L : Int) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 ≤ c) (hL : 0 ≤ L) (hlog : a*c ≤ b*b)
    (hpos : L*b < a) : L*c < b := by
  by_cases hz : c = 0
  · simp [hz, hb]
  · have hc1 : 0 < c := by omega
    have h1 : 0 < c*(a-L*b) := Int.mul_pos hc1 (by omega)
    by_cases h : L*c < b
    · exact h
    · have h2 : 0 ≤ b*(L*c-b) := Int.mul_nonneg (by omega) (by omega)
      grind

-- High block >= 3/4 of low block implies >= 1/3 of total mass.
theorem highMass (lo hi : Int) (_hlo : 0 ≤ lo) (hhi : 0 ≤ hi)
    (h : 3*lo ≤ 4*hi) : lo+hi ≤ 3*hi := by omega

theorem coefficientGain (i : Int) (hi : 0 ≤ i) :
    4096*3*(i+1) ≤ 2*(2*4096*(i+1)-i) := by omega

-- Cleared-denominator estimates in the variable-radix construction.
theorem radixEvaluation : (8* (383+516) : Nat) < 4*5*383 := by decide

theorem accumulatedCost : (2*4 : Nat) < 31 := by decide

theorem floorBase (m b : Int) (hm : 24 ≤ m) (hb : m-12 ≤ 12*b) :
    m ≤ 24*b := by omega

theorem highBudget (m a d i : Int) (hm : 0 ≤ m) (_ha : 1 ≤ a)
    (ham : a ≤ m) (_hd : 0 ≤ d) (hdm : d ≤ 2*m) (hi : 0 ≤ i)
    (hid : i ≤ d) : (a-1)*(d-i) ≤ 2*m*m := by
  have h1 : 0 ≤ (m-a+1)*(d-i) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ m*(2*m-d+i) := Int.mul_nonneg hm (by omega)
  grind

theorem countBudget (m I : Int) (hm : 0 ≤ m) (hI : I ≤ 2*m) :
    I*(3*m*m) ≤ 6*m*m*m := by
  have h : 0 ≤ (2*m-I)*(3*m*m) := Int.mul_nonneg (by omega)
    (Int.mul_nonneg (Int.mul_nonneg (by decide) hm) hm)
  grind

theorem carryIdentity (t A : Int) : A*(t+1)=(A-1)*t+(t+A) := by grind

#print axioms centralFactor
#print axioms ratioSlack
#print axioms signStep
#print axioms highMass
#print axioms coefficientGain
#print axioms radixEvaluation
#print axioms accumulatedCost
#print axioms floorBase
#print axioms highBudget
#print axioms countBudget
#print axioms carryIdentity
end ZigzagRadix12
