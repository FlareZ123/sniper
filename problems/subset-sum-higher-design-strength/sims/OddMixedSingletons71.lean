import Std

namespace OddMixedSingletons71

-- A grid integer cannot have remainder 0 or q-1 modulo another
-- prime divisor q >= p; these purely integer lemmas need no primality.
theorem grid_remainder_zero (d l q m s : Int)
    (hl : 0 < l) (hld : l < d) (hdq : d < q)
    (h : d*(q*s) = l*(q*m-1)) : False := by
  have hdiv : l = q*(l*m-d*s) := by grind
  have hq : 0 < q := by omega
  by_cases ht : 1 ≤ l*m-d*s
  · have hb : q ≤ q*(l*m-d*s) := by
      calc
        q = q*1 := by simp
        _ ≤ q*(l*m-d*s) := Int.mul_le_mul_of_nonneg_left ht (by omega)
    omega
  · have hb : q*(l*m-d*s) ≤ 0 := by
      have hx : l*m-d*s ≤ 0 := by omega
      exact Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hx
    omega

theorem grid_remainder_last (d l q m s : Int)
    (hl : 0 < l) (hld : l < d) (hdq : d < q)
    (h : d*(q*s+q-1) = l*(q*m-1)) : False := by
  have hdiv : d-l = q*(d*s+d-l*m) := by grind
  have hq : 0 < q := by omega
  by_cases ht : 1 ≤ d*s+d-l*m
  · have hb : q ≤ q*(d*s+d-l*m) := by
      calc
        q = q*1 := by simp
        _ ≤ q*(d*s+d-l*m) := Int.mul_le_mul_of_nonneg_left ht (by omega)
    omega
  · have hb : q*(d*s+d-l*m) ≤ 0 := by
      have hx : d*s+d-l*m ≤ 0 := by omega
      exact Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hx
    omega

-- The numerator identity used in the other-prime balance comparison.
theorem other_prime_balance (q m k s : Int) :
    (m-1)*(k-q*s)-(q-1)*s = k*(m-1)-(q*m-1)*s := by grind

-- The grid condition propagates multiplicatively over divisors.
theorem grid_product (d l a b x y : Int)
    (ha : l*(a-1)=d*x) (hb : l*(b-1)=d*y) :
    l*(a*b-1)=d*(a*y+x) := by
  calc
    l*(a*b-1)=a*(l*(b-1))+l*(a-1) := by grind
    _ = a*(d*y)+d*x := by rw [ha,hb]
    _ = d*(a*y+x) := by grind

-- A positive grid fraction <= 1/2 has a strictly subunit floor correction.
theorem floor_correction (d l t : Int) (hl : 0 ≤ l) (hd : 0 < d)
    (hld : 2*l ≤ d) (ht : 1 ≤ t) :
    0 ≤ l*(t-1) ∧ l*(t-1) < d*t := by
  constructor
  · exact Int.mul_nonneg hl (by omega)
  · have hlt : l < d := by omega
    have hb : l*t < d*t := Int.mul_lt_mul_of_pos_right hlt (by omega)
    have hb' : l*(t-1)=l*t-l := by grind
    omega

-- The small-size root-fiber budget a+b-1 <= a*b.
theorem root_budget (a b : Int) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    a+b-1 ≤ a*b := by
  have h : 0 ≤ (a-1)*(b-1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Clearing denominators in the strict endpoint inequality (14).
theorem short_endpoint (p m : Int) (hp : 3 ≤ p) (hm : p*(p+2) ≤ m) :
    (p-1)*(m-2) > (m-1)+(p-1)*(2*p-2) := by
  have hd : 0 ≤ (p-2)*(m-p*(p+2)) := Int.mul_nonneg (by omega) (by omega)
  have he : 0 ≤ (p-3)*(p*p) := Int.mul_nonneg (by omega) (Int.mul_nonneg (by omega) (by omega))
  have hf : 0 ≤ (p-3)*p := Int.mul_nonneg (by omega) (by omega)
  have hg : 0 ≤ (p-3)*(p-3) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Cleared-denominator form of the quadratic binomial ratio bound (9).
theorem quadratic_ratio (m : Int) (hm : 9 ≤ m) :
    (2*m-3)*(2*m-6) > 18*m := by
  have h : 0 ≤ m*(m-9) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms grid_remainder_zero
#print axioms grid_remainder_last
#print axioms other_prime_balance
#print axioms grid_product
#print axioms floor_correction
#print axioms root_budget
#print axioms short_endpoint
#print axioms quadratic_ratio
end OddMixedSingletons71
