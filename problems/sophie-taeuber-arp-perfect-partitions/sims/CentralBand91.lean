import Std

namespace Agent91

/-- The exact integer residual for a centered articulation strip of half-width t.
    K is its area, S is the sum of clipping legs, Q is their squared sum. -/
theorem centered_residual (r p t S Q K J : Int)
    (hK : K = 8*p*t - 2*t*t - 2*t*S - Q)
    (hJ : J = (16*r-3)*t - 12*p - 3*S) :
    J*(12*p-3*t-3*S) = 24*(r*K-6*p*p+r*Q)+9*(S+t)*(S+t) := by
  subst K
  subst J
  grind

/-- Zero residual forces a strict area deficit relative to the global mean. -/
theorem centered_zero (r p t S Q K : Int)
    (hK : K = 8*p*t - 2*t*t - 2*t*S - Q)
    (hJ : (16*r-3)*t - 12*p - 3*S = 0) :
    24*r*(6*p*p-r*K) = 24*r*r*Q + 9*r*(S+t)*(S+t) := by
  have h := centered_residual r p t S Q K 0 hK (Eq.symm hJ)
  grind

/-- An elementary integral gate: no nonzero residual has size below one. -/
theorem integer_gate (J A E : Int) (hA : 0 < A) (h : J*A = E)
    (hlo : -A < E) (hhi : E < A) : J = 0 := by
  have hc : J = 0 ∨ J <= -1 ∨ 1 <= J := by omega
  rcases hc with hz | hneg | hpos
  · exact hz
  · have hh := Int.mul_le_mul_of_nonneg_right hneg (Int.le_of_lt hA)
    rw [h] at hh
    omega
  · have hh := Int.mul_le_mul_of_nonneg_right hpos (Int.le_of_lt hA)
    rw [h] at hh
    simp at hh
    omega

end Agent91
