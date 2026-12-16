import Std

namespace DEI

-- All identities are polynomial identities with denominators cleared.
theorem envelope_identity (a b h q t x D p : Int)
    (hx : x = q+t) (hb : b = a*t-h) :
    4*(a*q+b)*D-a*(q*q+2*q+p)-2*b*(q+2-p)
      = 4*a*x*D-a*(x*x+2*x)-4*h*D+2*h*q
        +a*(t*t+2*t)-p*(a+2*b)-4*b*(1-p) := by
  subst x
  subst b
  grind

theorem H_gap_numerator (c : Int) :
    (8*c-6)*(c*(2*c+3))-3*c*c*(2*(c+2))-2*(c+2)
      = 10*c*c*c-20*c-4 := by grind

theorem H_gap_positive (c : Int) (hc : 2 ≤ c) :
    0 < (8*c-6)*(c*(2*c+3))-3*c*c*(2*(c+2))-2*(c+2) := by
  rw [H_gap_numerator]
  have h : 0 ≤ c*(c-2)*(c+2) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have hid : 10*c*c*c-20*c-4 = 10*(c*(c-2)*(c+2))+20*c-4 := by grind
  rw [hid]
  omega

theorem correct_partial_index (q : Nat) : (q+2)/2 + q/2 = q+1-q%2 := by omega

theorem group_floor_identity (q : Nat) : (q+1)/2 = (q + q%2)/2 := by omega

#print axioms envelope_identity
#print axioms H_gap_positive
#print axioms correct_partial_index
#print axioms group_floor_identity
end DEI
