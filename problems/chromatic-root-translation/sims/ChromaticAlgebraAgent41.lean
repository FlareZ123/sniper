import Std

theorem diamond_factor (a t : Rat) :
    t^4 + a - t*(1-a-2*t^2) = (1+t)*(a-t+t^2+t^3) := by
  grind

theorem threshold_factor (t : Rat) :
    27*(t^3+t^2-t)+5 = (3*t-1)^2*(3*t+5) := by
  grind

theorem imag_factor (x : Int) :
    (x-1)^4 + 4 = (x^2+1)*(x^2-4*x+5) := by
  grind

theorem diamond_positive (a t : Rat) (ha : 5/27 < a) (ht : 0 <= t) :
    0 < t^4 + a - t*(1-a-2*t^2) := by
  have h1 : 0 <= (3*t-1)^2 := by
    rcases Rat.nonneg_total (3*t-1) with h | h
    · exact Rat.pow_nonneg h
    · have hneg : 0 <= (-(3*t-1))^2 := Rat.pow_nonneg h
      have heq : (-(3*t-1))^2 = (3*t-1)^2 := by grind
      rwa [heq] at hneg
  have h2 : 0 <= 3*t+5 := by grind
  have h3 : 0 <= (3*t-1)^2*(3*t+5) := Rat.mul_nonneg h1 h2
  have h4 := threshold_factor t
  have h5 : 0 < a-t+t^2+t^3 := by grind
  have h6 : 0 < 1+t := by grind
  have h7 : 0 < (1+t)*(a-t+t^2+t^3) := Rat.mul_pos h6 h5
  have h8 := diamond_factor a t
  grind

#print axioms diamond_factor
#print axioms threshold_factor
#print axioms imag_factor
#print axioms diamond_positive
