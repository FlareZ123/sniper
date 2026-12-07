import Std

namespace BalancedDyadicAgent5

-- The positive bin weights 1,2,... each have at most L slots.
-- Once the combinatorial packing supplies its standard staircase lower
-- bound, the quadratic consequence follows over integers.
theorem staircase_quadratic (B L t r W : Int)
    (hL : 0 ≤ L) (hr : 0 ≤ r ∧ r ≤ L)
    (hB : B=L*t+r)
    (hW : L*t*(t+1)+2*r*(t+1) ≤ 2*W) :
    B*B+B*L ≤ 2*L*W := by
  have h := Int.mul_le_mul_of_nonneg_left hW hL
  have hrem : 0 ≤ r*(L-r) := Int.mul_nonneg hr.1 (by omega)
  rw [hB]
  grind

-- No two prime-population differences can collide when their difference
-- sets intersect only at zero, and each summand map is injective.
theorem extend_sum_injection (u v x y : Int)
    (hs : u+x=v+y)
    (hsep : u-v=y-x → u-v=0) : u=v ∧ x=y := by omega

-- A zero-bin population is determined by the positive-bin total and h.
theorem zero_bin_forced (h a b P Q : Int)
    (ha : a+P=h-1) (hb : b+Q=h-1) (hPQ : P=Q) : a=b := by omega

-- All three positive differences for rank choices 1,2,3 are strictly
-- increasing in the prime variable. No primality hypothesis is needed.
theorem diff12_increases (p q : Int) (hp : 2 ≤ p) (h : p<q) :
    p*p-p < q*q-q := by
  have h1 : 0 < (q-p)*(q+p-1) := Int.mul_pos (by omega) (by omega)
  grind

theorem diff23_increases (p q : Int) (hp : 2 ≤ p) (h : p<q) :
    p*p*p-p*p < q*q*q-q*q := by
  have h1 : 0 < (q-p)*(q*q+p*q+p*p-q-p) := by
    apply Int.mul_pos (by omega)
    have hp2 : 0 ≤ p*(p-1) := Int.mul_nonneg (by omega) (by omega)
    have hq2 : 0 ≤ q*(q-1) := Int.mul_nonneg (by omega) (by omega)
    have hpq : 0 < p*q := Int.mul_pos (by omega) (by omega)
    grind
  grind

theorem diff13_increases (p q : Int) (hp : 2 ≤ p) (h : p<q) :
    p*p*p-p < q*q*q-q := by
  have h1 := diff12_increases p q hp h
  have h2 := diff23_increases p q hp h
  omega

#print axioms staircase_quadratic
#print axioms extend_sum_injection
#print axioms zero_bin_forced
#print axioms diff12_increases
#print axioms diff23_increases
#print axioms diff13_increases
end BalancedDyadicAgent5
