import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
def bit (x : Fin 8) (i : Nat) : Int := if x.val.testBit i then 1 else 0
def det3 (a b c : Fin 8) : Int :=
  bit a 0 * (bit b 1 * bit c 2 - bit b 2 * bit c 1) -
  bit a 1 * (bit b 0 * bit c 2 - bit b 2 * bit c 0) +
  bit a 2 * (bit b 0 * bit c 1 - bit b 1 * bit c 0)
theorem binary_minor_bound : ∀ a b c : Fin 8, -2 ≤ det3 a b c ∧ det3 a b c ≤ 2 := by decide
theorem two_by_two_minor_bound : ∀ a b : Fin 8,
    -1 ≤ bit a 0 * bit b 1 - bit a 1 * bit b 0 ∧
    bit a 0 * bit b 1 - bit a 1 * bit b 0 ≤ 1 := by decide
theorem four_stock_exists (p q a b c d : Nat) (hp : 11 ≤ p) (hq : q ≤ 2)
    (hs : a+b+c+d+q = p+1) : 3 ≤ a ∨ 3 ≤ b ∨ 3 ≤ c ∨ 3 ≤ d := by omega
theorem largest_stock_common_dominated (m r A epsilon : Nat)
    (hr : r ≤ 4) (hA : 3 ≤ A) (he : epsilon ≤ 1)
    (hn : 2*A+epsilon+r = 2*m+1) : r ≤ m := by omega
theorem deficit_large_stock (m r M A epsilon : Nat)
    (hr : r ≤ 4) (hA : 3 ≤ A) (he : epsilon ≤ 1)
    (hn : 2*A+epsilon+r = 2*m+1) (hm : M = 2*m+1-r)
    (hd : m - (M-(m+1)) ≤ 2) : r ≤ 2 := by omega
theorem small_interval_no_alias (p : Int) (hp : 11 ≤ p) (x y : Int)
    (hx : -6 ≤ x ∧ x ≤ 4) (hy : -6 ≤ y ∧ y ≤ 4)
    (hxy : p ∣ x-y) : x=y := by
  obtain ⟨k,hk⟩ := hxy
  by_cases hz : k = 0
  · subst k
    simp at hk
    omega
  · by_cases hlt : k < 0
    · have hh : p*k ≤ -p := by
        have hk1 : k ≤ -1 := by omega
        have hpos : 0 ≤ p := by omega
        simpa using Int.mul_le_mul_of_nonneg_left hk1 hpos
      omega
    · have hh : p ≤ p*k := by
        have hk1 : 1 ≤ k := by omega
        have hpos : 0 ≤ p := by omega
        simpa using Int.mul_le_mul_of_nonneg_left hk1 hpos
      omega
#print axioms binary_minor_bound
#print axioms two_by_two_minor_bound
#print axioms four_stock_exists
#print axioms largest_stock_common_dominated
#print axioms deficit_large_stock
#print axioms small_interval_no_alias
