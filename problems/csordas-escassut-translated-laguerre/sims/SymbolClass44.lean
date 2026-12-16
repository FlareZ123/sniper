import Std

set_option autoImplicit false
namespace SymbolClass44

-- Exact amplitude/phase formula for g=R cos(theta).
theorem amplitudePhase (R Rp Rpp p q c s : Rat)
    (h : c^2+s^2=1) :
    (Rp*c-R*p*s)^2 - (R*c)*(Rpp*c-2*Rp*p*s-R*q*s-R*p^2*c) =
      (Rp^2-R*Rpp)*c^2 + R^2*(p^2+q*s*c) := by
  have h' : R^2*p^2*(c^2+s^2) = R^2*p^2 := by rw [h]; grind
  grind

-- The numerical margin in the finite-symbol counterexample.
theorem phaseMargin (p b a c s : Rat)
    (hp : 98/100 <= p)
    (ha : -7/10000 <= a ∧ a <= 7/10000)
    (hb : -7/10000 <= b ∧ b <= 7/10000)
    (hc : 0 <= c^2 ∧ c^2 <= 1)
    (hs : -(1/2) <= s*c ∧ s*c <= 1/2) :
    0 < p^2 + b*s*c - a*c^2 := by
  have hp0 : 0 <= p-98/100 := by grind
  have hp1 : 0 <= p+98/100 := by grind
  have hp2 := Rat.mul_nonneg hp0 hp1
  have ha0 := Rat.mul_nonneg (show 0 <= 7/10000-a by grind) hc.1
  have ha1 := Rat.mul_nonneg (show 0 <= (7/10000 : Rat) by grind) (show 0 <= 1-c^2 by grind)
  have hb0 : -(7/20000) <= b*(s*c) := by
    by_cases h : 0 <= b
    · have h1 := Rat.mul_nonneg h (show 0 <= s*c+1/2 by grind)
      grind
    · have h1 := Rat.mul_nonneg (show 0 <= -b by grind) (show 0 <= 1/2-s*c by grind)
      grind
  grind

-- Quantitative bounds for the relative quadratic perturbation.
theorem smallQuadratic (a d x : Rat) (ha : 0 < a) (hd : 0 <= d)
    (hx : 0 <= x) (had : 100*d <= a) :
    2*d*x+d^2 <= (x^2+a^2)/50 := by
  have hxx := Rat.mul_nonneg hx hx
  have haa := Rat.mul_nonneg (show 0<=a by grind) (show 0<=a by grind)
  have hsq : 0 <= (x-a)^2 := by
    by_cases h : a <= x
    · have h0 : 0<=x-a := by grind
      have hh := Rat.mul_nonneg h0 h0
      grind
    · have h0 : 0<=a-x := by grind
      have hh := Rat.mul_nonneg h0 h0
      grind
  have h1 := Rat.mul_nonneg (show 0 <= a-100*d by grind) hx
  have h2 := Rat.mul_nonneg (show 0 <= a-100*d by grind) (show 0<=a+100*d by grind)
  grind

end SymbolClass44
#print axioms SymbolClass44.amplitudePhase
#print axioms SymbolClass44.phaseMargin
#print axioms SymbolClass44.smallQuadratic
