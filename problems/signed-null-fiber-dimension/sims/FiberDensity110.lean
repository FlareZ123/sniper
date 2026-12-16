import Std

namespace FiberDensity110

-- Number of retained positions in the prefix 1,...,n after deleting multiples of q.
theorem complement_density (n q : Nat) (_hq : 0 < q) :
    (q - 1) * n ≤ q * (n - n / q) := by
  have hdiv : q * (n / q) ≤ n := by
    simpa [Nat.mul_comm] using Nat.div_mul_le_self n q
  rw [Nat.sub_mul, Nat.mul_sub]
  omega

-- Three distinct integral numerators with pairwise spacing at least 2 cannot
-- lie in an interval of length 3. The analytic prefix cover uses a weaker 4 bound.
theorem three_spaced_span (a b c l : Int) (hab : a + 2 ≤ b)
    (hbc : b + 2 ≤ c) (hla : l ≤ a) : l + 4 ≤ c := by omega

theorem three_spaced_impossible (a b c l : Int) (hab : a + 2 ≤ b)
    (hbc : b + 2 ≤ c) (hla : l ≤ a) (hc : c ≤ l + 3) : False := by omega

-- A finite special-block count at any n beyond its protected starting index.
theorem sparse_block_count (n start total k : Nat) (hs : k*k*total ≤ start)
    (hn : start ≤ n) : k*k*total ≤ n := Nat.le_trans hs hn

-- The positive invertible coordinate transform of the planar construction.
def tr (x y : Int) : Int × Int := (x+y,x+2*y)

theorem tr_positive (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hn : x ≠ 0 ∨ y ≠ 0) : 0 < (tr x y).1 ∧ 0 < (tr x y).2 := by
  simp [tr]
  omega

theorem tr_inverse (x y : Int) :
    (2*(tr x y).1-(tr x y).2, (tr x y).2-(tr x y).1) = (x,y) := by
  simp [tr]
  omega

theorem tr_injective (x y u v : Int) (h : tr x y = tr u v) : x=u ∧ y=v := by
  simp [tr] at h
  omega

-- Bound the finite number of allowed integer coefficients by a power of 2.
theorem late_digit_count (k : Nat) : 2 * 2^k + 1 ≤ 2^(k+2) := by
  have h : 0 < 2^k := Nat.pow_pos (by decide : 0 < 2)
  simp [Nat.pow_add]
  omega

#print axioms complement_density
#print axioms three_spaced_span
#print axioms three_spaced_impossible
#print axioms sparse_block_count
#print axioms tr_positive
#print axioms tr_inverse
#print axioms tr_injective
#print axioms late_digit_count

end FiberDensity110
