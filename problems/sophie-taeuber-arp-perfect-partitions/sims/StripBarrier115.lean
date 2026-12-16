import Std

/-! Scalar arithmetic in the sharp strip obstruction and central-tile count.
The geometric projection and real counting estimates are in the manuscript. -/
namespace StripBarrier115

theorem multi_width (w l d : Nat) (hl : 2 ≤ l) (h : w*(l-1) ≤ d) :
    w ≤ d ∧ w*l ≤ 2*d := by
  have hw := Nat.mul_le_mul_left w (show 1 ≤ l-1 by omega)
  have he : w*l=w*(l-1)+w := by
    have hl' : l=(l-1)+1 := by omega
    calc
      w*l = w*((l-1)+1) := congrArg (w*·) hl'
      _ = w*(l-1)+w := by rw [Nat.mul_add]; simp
  constructor <;> omega

theorem strip_capacity (w l k d : Nat) (hw : w ≤ d) (h : k*l*w ≤ w+d) :
    k*l*w ≤ 2*d := by omega

theorem strip_width_square (w l d q : Nat) (h1 : w*l ≤ 2*d) (h2 : w ≤ q*l) :
    w*w ≤ 2*d*q := by
  have ha := Nat.mul_le_mul_left w h2
  have hb := Nat.mul_le_mul_right q h1
  grind

theorem central_factor (a b c : Nat) :
    a*b+b*c+c*a+a*a=(a+b)*(a+c) := by grind

theorem central_min (a b c : Nat) (hab : a ≤ b) (hac : a ≤ c) :
    3*a*a ≤ a*b+b*c+c*a := by
  have h1 := Nat.mul_le_mul_left a hab
  have h2 := Nat.mul_le_mul_right a hac
  have h3 := Nat.mul_le_mul hab hac
  grind

-- The final real comparison uses n^5 <= 2^19 d^6, so a bound d<n^(5/6)/10
-- would imply n^5 > 10^6 d^6, a contradiction.
theorem sharp_power_contradiction (n d : Nat) (hn : 0 < n)
    (h1 : n^5 ≤ 524288*d^6) (h2 : 1000000*d^6 < n^5) : False := by omega

theorem central_prime_divisibility (p b c : Nat) (h : p*(b+c)+b*c=p*p) :
    p ∣ b*c := by
  have h' : b*c=p*p-p*(b+c) := by omega
  rw [h']
  exact Nat.dvd_sub (Nat.dvd_mul_right p p) (Nat.dvd_mul_right p (b+c))

#print axioms multi_width
#print axioms strip_capacity
#print axioms strip_width_square
#print axioms central_factor
#print axioms central_min
#print axioms sharp_power_contradiction
#print axioms central_prime_divisibility
end StripBarrier115
