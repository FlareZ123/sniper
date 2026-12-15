import Std

namespace ZhaiInflation99

theorem carry_lt (q ell h r : Nat) (_hq : 0 < q)
    (hs : q*h+r < q*ell) : h < ell := by
  by_cases hlt : h < ell
  · exact hlt
  · have hle : ell ≤ h := by omega
    have hm := Nat.mul_le_mul_left q hle
    omega

theorem carry_payment (ell h t : Nat) (hcarry : h < ell) (ht : 1 ≤ t) :
    h ≤ (ell-1)*t := by
  have h1 : h ≤ ell-1 := by omega
  have h2 := Nat.mul_le_mul_left (ell-1) ht
  simpa using Nat.le_trans h1 (by simpa using h2)

theorem zero_carry_payment (ell h t : Nat) (hcarry : h < ell) (ht : 1 ≤ t) :
    h ≤ ell*t := by
  have h1 : h ≤ ell := by omega
  have h2 := Nat.mul_le_mul_left ell ht
  simpa using Nat.le_trans h1 (by simpa using h2)

theorem high_cost_nonzero (q n t ell h r : Int) :
    ell*(q*n*t) + q*h + r =
      (q*n*t+r) + h*(q*(n+1)) + q*n*((ell-1)*t-h) := by
  grind

theorem high_cost_zero (q n t ell h : Int) :
    ell*(q*n*t) + q*h = h*(q*(n+1)) + q*n*(ell*t-h) := by
  grind

theorem full_cycle (q n : Int) : n*(q*(n+1)) = (n+1)*(q*n) := by
  grind

theorem conductor_formula (q n t : Int) :
    (n-1)*(q*(n+1)) + q*n*t + (q-1) - q*n + 1 = q*n*(n+t-1) := by
  grind

theorem density_numerator (q n t : Int) :
    2*(q*n*(n+t-1)) - (q*n*(n-1)+2*(q-1)*n*t) =
      q*n*(n-1)+2*n*t := by
  grind

theorem ratio_ge (q n t : Int) (hq : 2 ≤ q) (hn : 1 ≤ n) :
    2*(n+t-1) ≤ q*(n-1)+2*t := by
  have hx : 0 ≤ (q-2)*(n-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem ratio_le (q n t : Int) (hq : 2 ≤ q) (ht : 0 ≤ t) :
    q*(n-1)+2*t ≤ q*(n+t-1) := by
  have hx : 0 ≤ (q-2)*t := Int.mul_nonneg (by omega) ht
  grind

end ZhaiInflation99

#print axioms ZhaiInflation99.carry_lt
#print axioms ZhaiInflation99.carry_payment
#print axioms ZhaiInflation99.zero_carry_payment
#print axioms ZhaiInflation99.high_cost_nonzero
#print axioms ZhaiInflation99.high_cost_zero
#print axioms ZhaiInflation99.full_cycle
#print axioms ZhaiInflation99.conductor_formula
#print axioms ZhaiInflation99.density_numerator
#print axioms ZhaiInflation99.ratio_ge
#print axioms ZhaiInflation99.ratio_le
