import Std
namespace PrimeBlockAgent1

theorem odd_cofactor_forces_power_exponent_zero
    (m n d : Nat) (hm : m % 2 = 1) (heq : m = 2^d * n) : d = 0 := by
  by_cases hd : d = 0
  · exact hd
  · have heven : 2^d % 2 = 0 := by
      cases d with
      | zero => contradiction
      | succ k => simp [Nat.pow_succ]
    have hm' : (2^d * n) % 2 = 1 := by simpa [heq] using hm
    simp [Nat.mul_mod, heven] at hm'

theorem singleton_ratio_scale_is_one
    (m n R : Nat) (d : Nat) (hmOdd : m % 2 = 1)
    (hR : R = 2^d) (hm : m = R*n) : R = 1 := by
  have hd0 := odd_cofactor_forces_power_exponent_zero m n d hmOdd (by simpa [hR] using hm)
  simp [hR, hd0]

theorem ternary_fourth_power_remainder
    (y z s : Int) (hs : s*s=1) :
    y^4 - (s*(1-2*z)*y+z^2-z) =
      (y^2-s*y+z)*(y^2+s*y+1-z) := by
  grind

theorem small_divisible_remainder_is_zero
    (p r : Int) (hp : 0 < p) (hdiv : p ∣ r)
    (hlo : -p < r) (hhi : r < p) : r = 0 := by
  rcases hdiv with ⟨k, hk⟩
  by_cases hk0 : k = 0
  · simpa [hk0] using hk
  · by_cases hkpos : 0 < k
    · have hkge : 1 ≤ k := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hkge (Int.le_of_lt hp)
      rw [Int.mul_one, ← hk] at hmul
      omega
    · have hkneg : k ≤ -1 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hkneg (Int.le_of_lt hp)
      rw [Int.mul_neg_one, ← hk] at hmul
      omega

theorem singleton_ratio_remainder_vanishes
    (p m n R : Int) (hp : 0 < p)
    (rhs : Int) (hrel : (m - R*n)*p = rhs)
    (hdiv : p ∣ rhs) (hlo : -p < rhs) (hhi : rhs < p) : m = R*n := by
  have hr0 := small_divisible_remainder_is_zero p rhs hp hdiv hlo hhi
  have hprod : (m-R*n)*p = 0 := by rw [hrel, hr0]
  have hor := Int.mul_eq_zero.mp hprod
  rcases hor with hm | hp0
  · omega
  · omega

theorem three_congruent_points_are_consecutive
    (x y z h : Int) (hpos : 0 < h)
    (hxy : h ∣ y - x) (hyz : h ∣ z - y)
    (hord : x < y ∧ y < z) (hspan : z - x < 3*h) :
    y - x = h ∧ z - y = h := by
  rcases hxy with ⟨u, hu⟩
  rcases hyz with ⟨v, hv⟩
  have huPos : 0 < u := by
    by_cases hu0 : u ≤ 0
    · have hprod : h*u ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hpos) hu0
      rw [← hu] at hprod
      omega
    · omega
  have hvPos : 0 < v := by
    by_cases hv0 : v ≤ 0
    · have hprod : h*v ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hpos) hv0
      rw [← hv] at hprod
      omega
    · omega
  have hsum : h*(u+v) = z-x := by
    calc
      h*(u+v) = h*u + h*v := by simp [Int.mul_add]
      _ = (y-x)+(z-y) := by rw [hu, hv]
      _ = z-x := by omega
  have huv : u+v < 3 := by
    by_cases hlt : u+v < 3
    · exact hlt
    · have hn' : 3 ≤ u+v := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hn' (Int.le_of_lt hpos)
      rw [hsum] at hmul
      omega
  have hu1 : u = 1 := by omega
  have hv1 : v = 1 := by omega
  constructor
  · rw [hu, hu1]
    simp
  · rw [hv, hv1]
    simp

theorem three_consecutive_modulus_hits_three
    (x h : Int) (hh : h % 3 = 1 ∨ h % 3 = 2)
    (hx : x % 3 = 1 ∨ x % 3 = 2) :
    (x % 3 = 0) ∨ ((x+h) % 3 = 0) ∨ ((x+2*h) % 3 = 0) := by
  rcases hh with hh | hh <;> rcases hx with hx | hx <;> omega

theorem three_congruent_primes_impossible
    (x y z h : Int)
    (hh : h % 3 = 1 ∨ h % 3 = 2)
    (hxy : h ∣ y - x) (hyz : h ∣ z - y)
    (hord : x < y ∧ y < z) (hspan : z - x < 3*h)
    (hx : x % 3 ≠ 0) (hy : y % 3 ≠ 0) (hz : z % 3 ≠ 0) : False := by
  have hcon := three_congruent_points_are_consecutive x y z h
    (by omega) hxy hyz hord hspan
  have hx' : x % 3 = 1 ∨ x % 3 = 2 := by omega
  have hhit := three_consecutive_modulus_hits_three x (y-x) (by omega) hx'
  have hyEq : y = x + (y-x) := by omega
  have hzEq : z = x + 2*(y-x) := by omega
  rw [← hyEq, ← hzEq] at hhit
  omega

#print axioms odd_cofactor_forces_power_exponent_zero
#print axioms singleton_ratio_scale_is_one
#print axioms ternary_fourth_power_remainder
#print axioms small_divisible_remainder_is_zero
#print axioms singleton_ratio_remainder_vanishes
#print axioms three_congruent_points_are_consecutive
#print axioms three_congruent_primes_impossible
end PrimeBlockAgent1
