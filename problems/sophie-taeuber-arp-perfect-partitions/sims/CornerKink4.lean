import Std

namespace CornerKink4

-- Every source width is strictly larger than its paired target width.
-- In a bijective pairing of the same finite multiset, this is impossible.
theorem sum_lt_of_pairwise_lt : (xs ys : List Nat) →
    xs.length = ys.length → xs ≠ [] →
    (∀ i (hi : i < xs.length) (hj : i < ys.length), ys[i] < xs[i]) →
    ys.sum < xs.sum := by
  intro xs
  induction xs with
  | nil => simp
  | cons x xs ih =>
    intro ys hlen hn hlt
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hxy : y < x := by
        exact hlt 0 (by simp) (by simp)
      have hl : xs.length = ys.length := by simpa using hlen
      cases xs with
      | nil =>
        have hys : ys = [] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
        subst ys
        simpa using hxy
      | cons x' xs' =>
        have ht : ∀ i (hi : i < (x' :: xs').length) (hj : i < ys.length),
            ys[i] < (x' :: xs')[i] := by
          intro i hi hj
          exact hlt (i+1) (by simp; omega) (by simp; omega)
        have hh := ih ys hl (by simp) ht
        simp only [List.sum_cons] at hh ⊢
        omega

theorem perm_sum_eq (xs ys : List Nat) (hp : List.Perm xs ys) : xs.sum = ys.sum := by
  induction hp with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp only [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem no_decreasing_width_permutation (xs ys : List Nat)
    (hp : List.Perm xs ys) (hn : xs ≠ [])
    (hlt : ∀ i (hi : i < xs.length) (hj : i < ys.length), ys[i] < xs[i]) : False := by
  have h := sum_lt_of_pairwise_lt xs ys hp.length_eq hn hlt
  have hs := perm_sum_eq xs ys hp
  omega

-- An injection from corner kinks to corner straight ends implies
-- the corresponding count inequality for non-corner ends.
theorem interior_count (s c t : Nat) (hc : c ≤ s) (ht : t ≤ s)
    (hinj : s-c ≤ s-t) : t ≤ c := by omega

-- A genuine internal kink level strictly between two grid levels
-- forces at least two grid steps in the kinked tile.
theorem kink_grid (g a b k : Nat) (hg : 0 < g)
    (h₁ : g*a < g*k) (h₂ : g*k < g*b) : 2*g ≤ g*b-g*a := by
  have ha : a < k := by
    by_cases h : a < k
    · exact h
    · have := Nat.mul_le_mul_left g (by omega : k ≤ a)
      omega
  have hb : k < b := by
    by_cases h : k < b
    · exact h
    · have := Nat.mul_le_mul_left g (by omega : b ≤ k)
      omega
  have h := Nat.mul_le_mul_left g (by omega : a+2 ≤ b)
  rw [Nat.mul_add] at h
  omega

-- Corner-pairing strict width: the diagonal consumes the tail of
-- the source transverse interval, not its entire width.
theorem corner_width_strict (a y b : Nat) (ha : a < y) (hy : y < b) : b-y < b-a := by omega

-- The central span deficit follows by clearing the positive denominator.
-- Span <= L + 10W - A/(2W), with A > 10000W^2.
theorem span_deficit (W A L span : Int) (hW : 0 < W)
    (hA : 10000*W*W < A) (hspan : 2*W*span ≤ 2*W*L + 20*W*W - A) :
    3*W*span ≤ 3*W*L-A := by
  have h := Int.mul_nonneg (by omega : 0 ≤ W) (by omega : 0 ≤ W)
  grind

#print axioms sum_lt_of_pairwise_lt
#print axioms no_decreasing_width_permutation
#print axioms interior_count
#print axioms kink_grid
#print axioms corner_width_strict
#print axioms span_deficit

end CornerKink4
