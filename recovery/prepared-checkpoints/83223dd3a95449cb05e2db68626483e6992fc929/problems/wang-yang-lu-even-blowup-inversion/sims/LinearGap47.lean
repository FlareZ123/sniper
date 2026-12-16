import Std

namespace LinearGap47

/-- The deletion-cost minimization is additive when the underlying cost is. -/
theorem additive_min {A B : Type} (f : A → Nat) (g : B → Nat)
    (a : A) (b : B) (ha : ∀ x, f a ≤ f x) (hb : ∀ y, g b ≤ g y) :
    ∀ x y, f a + g b ≤ f x + g y := by
  intro x y
  exact Nat.add_le_add (ha x) (hb y)

/-- Every m factors of excess four give the sharp lower bound 3m. -/
theorem sharp_linear_lower (n m k : Nat) (h : 3 * (4 * m) + 4 * n ≤ 4 * k) :
    n + 3 * m ≤ k := by omega

theorem exact_linear (n m k : Nat) (h : 3 * (4 * m) + 4 * n ≤ 4 * k)
    (hu : k ≤ n + 3 * m) : k = n + 3 * m := by omega

theorem exact_gap (n m : Nat) : (n + 4 * m) - (n + 3 * m) = m := by omega

theorem padded_order (n : Nat) : 9 * (n / 9) + n % 9 = n := by omega

theorem gap_one_small (n rho e : Nat) (hn : n ≤ 12) (hrho : rho + 5 ≤ n)
    (hsharp : 3 * rho ≤ 4 * e) : rho - e ≤ 1 := by omega

#print axioms additive_min
#print axioms sharp_linear_lower
#print axioms exact_linear
#print axioms exact_gap
#print axioms padded_order
#print axioms gap_one_small
end LinearGap47
