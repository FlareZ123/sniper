import Std

namespace SandwichAligned42

-- The symmetric product cancels the separate first-order terms into x+y.
theorem symmetric_expansion (x y u v l a b c d : Int) :
    (1+x*l+x*x*a)*(u+y*v+y*y*b) +
      (1+y*l+y*y*c)*(u+x*v+x*x*d) -
      2*u - (x+y)*(l*u+v) =
    x*x*(a*(u+y*v+y*y*b)+d*(1+y*l)) +
    y*y*(c*(u+x*v+x*x*d)+b*(1+x*l)) + 2*x*y*l*v := by
  grind

-- After replacing x,y by multiples of q, the quadratic remainder is a
-- multiple of q^2; the sum of the linear terms has the stronger s factor.
theorem symmetric_remainder (q x y u v l a b c d s k : Int)
    (hs : q*x+q*y = s*k) :
    exists z : Int,
      (1+(q*x)*l+(q*x)*(q*x)*a)*(u+(q*y)*v+(q*y)*(q*y)*b) +
      (1+(q*y)*l+(q*y)*(q*y)*c)*(u+(q*x)*v+(q*x)*(q*x)*d) -
      2*u = s*k*(l*u+v) + q*q*z := by
  refine ⟨x*x*(a*(u+q*y*v+q*y*(q*y)*b)+d*(1+q*y*l)) +
    y*y*(c*(u+q*x*v+q*x*(q*x)*d)+b*(1+q*x*l)) + 2*x*y*l*v, ?_⟩
  have he := symmetric_expansion (q*x) (q*y) u v l a b c d
  rw [hs] at he
  grind

-- If both scaled arguments are even and their sum is divisible by four,
-- the paired linear remainder can be divided by two without losing parity.
theorem dyadic_linear (x y u v l a b c d k : Int)
    (hs : 2*x+2*y = 4*k) :
    exists z : Int,
      (1+(2*x)*l+(2*x)*(2*x)*a)*(u+(2*y)*v+(2*y)*(2*y)*b) +
      (1+(2*y)*l+(2*y)*(2*y)*c)*(u+(2*x)*v+(2*x)*(2*x)*d) -
      2*u = 4*z := by
  obtain ⟨z, hz⟩ := symmetric_remainder 2 x y u v l a b c d 4 k hs
  refine ⟨k*(l*u+v)+z, ?_⟩
  grind

-- Distinct q-sized blocks are needed if the normalized units agree mod q
-- and a candidate pair is shorter than q.
theorem short_block_no_alias (a c q : Nat) (hq : 0 < q)
    (hac : a < c) (hshort : c-a < q) : a % q ≠ c % q := by
  intro he
  have ha := Nat.mod_add_div a q
  have hc := Nat.mod_add_div c q
  have hdiv := Nat.div_le_div_right (c := q) (Nat.le_of_lt hac)
  have hlt : a/q < c/q := by
    by_cases heq : a/q = c/q
    · rw [heq, he] at ha
      omega
    · omega
  have hmul := Nat.mul_le_mul_left q (show a/q+1 ≤ c/q by omega)
  rw [Nat.mul_add, Nat.mul_one] at hmul
  omega

-- If the lower valuations differ, the two nonzero numbers cannot share the
-- same valuation. This is the arithmetic form used after exact factorization.
theorem distinct_exponents (m r r' l w delta : Nat) (hr : r < r')
    (hl : 2*l ≤ m+r) : m+r-2*l+w+delta < m+r'-2*l+w+delta := by
  omega

#print axioms symmetric_expansion
#print axioms symmetric_remainder
#print axioms dyadic_linear
#print axioms short_block_no_alias
#print axioms distinct_exponents

end SandwichAligned42
