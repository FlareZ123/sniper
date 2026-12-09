import Std

theorem residueNumerator (q N l s : Int) :
  s*(N-l-2) - (q-s)*(l-1) = s*(N-3) - q*(l-1) := by grind

theorem baseH7 : (4^6 * 6^6 : Nat) > 720 * (625*7^3) := by decide
theorem multiplierFive : (256 * 24^4 : Nat) > 24 * 5 * 25^4 := by decide
theorem smallMixedSeven : (80730 : Nat) > 200 * 7^2 * 6 := by decide
theorem largerMixed : (243 * 11^2 : Nat) > 120 * 200 := by decide

theorem residualFive (q : Int) (hq : 7 <= q) :
    5*q-3 <= 2*(4*q-6) := by omega
theorem smallFiberBound (q k : Nat) (hq : 3 <= q) (hk : k < q) :
    k*(k+1)+4 < 2*q*q := by
  have h1 := Nat.mul_le_mul (by omega : k <= q-1) (by omega : k+1 <= q)
  have h2 : (q-1)*q+q=q*q := by
    have he : q-1+1=q := by omega
    calc (q-1)*q+q = (q-1+1)*q := by simp [Nat.add_mul]
      _ = q*q := by rw [he]
  have h3 : q*q >= 9 := by
    have h := Nat.mul_le_mul hq hq
    omega
  rw [Nat.mul_assoc 2 q q, Nat.two_mul]
  omega

#print axioms residueNumerator
#print axioms baseH7
#print axioms multiplierFive
#print axioms smallMixedSeven
#print axioms largerMixed
#print axioms residualFive
#print axioms smallFiberBound
