import Std

/-! Elementary kernel-checked algebra supporting the exact parity obstruction.
The quadratic-order, valuation and logarithmic estimates are proved in the note. -/

theorem halfBetaNorm (D M c Y t : Int) :
    t*(D*M-c*Y)^2-c*(D*t*Y-M)^2 =
      (D^2*t-c)*(M^2-t*c*Y^2) := by grind

theorem oddMultiplierGap (D M c Y t : Int) :
    (M^2+t*c*Y^2)*(D^2*t+c)-4*M*Y*D*t*c-
      (D^2*t-c)*(M^2-t*c*Y^2) = 2*c*(D*t*Y-M)^2 := by grind

theorem evenMultiplierGap (M c Y t : Int) :
    (M^2+t*c*Y^2)-(M^2-t*c*Y^2) = 2*t*c*Y^2 := by grind

theorem absParity (a b : Int) : (2*a-b).natAbs % 2 = b.natAbs % 2 := by omega

theorem pairedExponent (h x : Int) :
    max (2*x-h) (h-2*x) = h + 2*(max 0 (-min x (h-x)) - max 0 (min x (h-x))) := by
  omega

theorem squareDenominator (a b : Nat) (hb : b > 0) (hc : a.Coprime b)
    (hd : b^2 ∣ 2*a^2) : b = 1 := by
  have hcp : (b^2).Coprime (a^2) := hc.symm.pow 2 2
  have h2 : b^2 ∣ 2 := hcp.dvd_of_dvd_mul_right hd
  have hle : b^2 ≤ 2 := Nat.le_of_dvd (by decide) h2
  by_cases hb2 : b < 2
  · omega
  · have hb' : 2 ≤ b := by omega
    have hm : 4 ≤ b^2 := by
      simpa [Nat.pow_succ] using Nat.mul_le_mul hb' hb'
    omega

#print axioms halfBetaNorm
#print axioms oddMultiplierGap
#print axioms evenMultiplierGap
#print axioms absParity
#print axioms pairedExponent
#print axioms squareDenominator
