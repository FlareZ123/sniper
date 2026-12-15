import Lean

set_option maxHeartbeats 2000000

-- Polynomial identities and inequalities used in the arbitrary-valency proof.
theorem quadraticDecrease (A B t T : Rat)
    (hA : 0 ≤ A) (_ht : 0 ≤ t) (hT : t ≤ T) (hB : 2*A*T < B) :
    A*T*T-B*T ≤ A*t*t-B*t := by
  have h1 : 0 ≤ A*(T-t) := Rat.mul_nonneg hA (by grind)
  have h2 : 0 ≤ (T-t)*(B-A*(T+t)) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem endpointRewrite (a b c t S : Rat) (ht : t=a*b-a-b) :
    S*t*t-5*t+a*b*c-a*b-a*c-b*c+a+b+c = S*t*t+(c-6)*t+c := by
  grind

theorem terminalSquare (c : Rat) :
    3*(c*(c-2))*(c*(c-2))+c*(c-6)*(c*(c-2))+c*c = c*c*(2*c-5)*(2*c-5) := by
  grind

theorem discriminantSquare (c t : Rat) :
    12*(3*t*t+c*(c-6)*t+c*c) = (6*t+c*(c-6))*(6*t+c*(c-6))+c*c*(12-(c-6)*(c-6)) := by
  grind

theorem diagonalCoefficientNegative (k : Rat) (h1 : 2 ≤ k) (h2 : k ≤ 8/3) :
    2*k*k-7*k+4 < 0 := by
  have h3 : 0 ≤ (k-2)*(8/3-k) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem endpointDiscriminant (c : Rat) (h1 : 18/7 ≤ c) (h2 : c < 4) :
    0 < 12-(c-6)*(c-6) := by
  have h3 : 0 ≤ (c-18/7)*(66/7-c) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem diagonalEndpoint (c t : Rat) (hc1 : 2 ≤ c) (hc2 : c ≤ 18/7)
    (_ht1 : 0 ≤ t) (ht2 : t ≤ c*(c-2)) :
    c*c*(2*c-5)*(2*c-5) ≤ 3*t*t+c*(c-6)*t+c*c := by
  have h1 : 0 ≤ c*(c-2) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ c*(18-7*c) := Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 ≤ (c*(c-2)-t)*(c*(6-c)-3*(c*(c-2)+t)) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h4 := terminalSquare c
  grind

theorem positiveGapAfterNormalization (m n a b E : Rat)
    (_hm : 0 < m) (h : 0 ≤ 8*m-n) (hab : 0 < a*b-m*(a+b))
    (hE : E ≥ (a*b-m*(a+b))*(8*m-n)) : 0 ≤ E := by
  have hp := Rat.mul_nonneg (Rat.le_of_lt hab) h
  grind

#print axioms quadraticDecrease
#print axioms endpointRewrite
#print axioms terminalSquare
#print axioms discriminantSquare
#print axioms diagonalCoefficientNegative
#print axioms endpointDiscriminant
#print axioms diagonalEndpoint
#print axioms positiveGapAfterNormalization
