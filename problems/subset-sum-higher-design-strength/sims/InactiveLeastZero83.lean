import Std

namespace InactiveLeastZero83

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun z i => z * (n-i)) 1) /
      ((List.range k).foldl (fun z i => z * (i+1)) 1)

theorem high_numeric :
    32*300^3 < choose 300 40 ∧
    8*301^8 < choose 301 40 ∧
    2*4^7*98^7 < choose 98 40 := by decide +kernel

theorem large_prime_numeric :
    32*2808^3 < choose 2808 20 ∧
    8*2809^8 < choose 2809 20 ∧
    2*2^7*1404^7 < choose 1404 20 := by decide +kernel

theorem large_prime_low_numeric :
    53^2-3 > 48*53 ∧ (53:Nat)^3 > 46080 ∧
    2809 > (1536:Nat) ∧ (53:Nat)^3 > 15360 := by decide +kernel

theorem nine_p (g p : Int) (hp : 3 <= p) (hg : 81 <= g)
    (hs : p*p <= g) : 9*p <= g := by
  by_cases h : p <= 9
  · omega
  · have hh : 0 <= p*(p-9) := Int.mul_nonneg (by omega) (by omega)
    grind

theorem small_mass_margin (p : Int) (hp : 3 <= p) :
    2*(p*(p+1)+p)+3*(p+1)^2 < 10*(p*p-1) := by
  have h : 0 <= (p-3)*(5*p+5) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem third_band_margin (g p : Int) (hp : 3 <= p) (hg : 81 <= g)
    (h9 : 9*p <= g) : 6*(12*p+8)+3*p < g*g := by
  have h : 81*g <= g*g := Int.mul_le_mul_of_nonneg_right hg (by omega)
  omega

theorem fourth_band_margin (g : Int) (hg : 81 <= g) :
    g^4 > g^3+140*g^2 := by
  have h : 0 < g*g*(g*g-g-140) := by
    have h1 : 81*g <= g*g := Int.mul_le_mul_of_nonneg_right hg (by omega)
    exact Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  grind

end InactiveLeastZero83

#print axioms InactiveLeastZero83.high_numeric
#print axioms InactiveLeastZero83.large_prime_numeric
#print axioms InactiveLeastZero83.large_prime_low_numeric
#print axioms InactiveLeastZero83.nine_p
#print axioms InactiveLeastZero83.small_mass_margin
#print axioms InactiveLeastZero83.third_band_margin
#print axioms InactiveLeastZero83.fourth_band_margin
