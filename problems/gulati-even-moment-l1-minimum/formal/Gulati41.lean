import Std

namespace Gulati41
open Lean.Grind

section Ordered
variable {R : Type} [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R]

/-- The nonzero sign of the difference of two cumulative count indicators. -/
def witness (x y : Nat → R) (i : Nat) (t : R) (pos : Bool) : Prop :=
  if pos then y i ≤ t ∧ t < x i else x i ≤ t ∧ t < y i

/-- Opposite-sign witnesses for increasing sample points must occur in
    decreasing index order, for strictly decreasing lists of both nodes. -/
theorem opposite_witness_order (x y : Nat → R)
    (d : Nat) (hx : ∀ i j, i < j → j < d → x j < x i)
    (hy : ∀ i j, i < j → j < d → y j < y i)
    (i j : Nat) (hjd : j < d) (t u : R) (p q : Bool) (htu : t ≤ u) (hpq : p ≠ q)
    (hi : witness x y i t p) (hj : witness x y j u q) : j < i := by
  by_cases hji : j < i
  · exact hji
  have hij : i ≤ j := by omega
  have hxm : x j ≤ x i := by
    rcases Nat.eq_or_lt_of_le hij with h | h
    · grind
    · have h' := hx i j h hjd
      grind
  have hym : y j ≤ y i := by
    rcases Nat.eq_or_lt_of_le hij with h | h
    · grind
    · have h' := hy i j h hjd
      grind
  cases p <;> cases q <;> simp [witness] at hi hj hpq <;> grind

/-- A nonzero alternating sequence of cumulative-count signs has at most
    d terms, provided each sign is witnessed by a summand among d pairs.
    Positive weights ensure the witness property for actual signed sums.
    This is an arbitrary-length bound, not an enumeration of samples. -/
theorem alternating_samples_bound (x y : Nat → R)
    (d n : Nat)
    (hx : ∀ i j, i < j → j < d → x j < x i)
    (hy : ∀ i j, i < j → j < d → y j < y i) (ix : Nat → Nat) (t : Nat → R) (pos : Nat → Bool)
    (hb : ∀ k, k < n → ix k < d)
    (hw : ∀ k, k < n → witness x y (ix k) (t k) (pos k))
    (ht : ∀ k, k+1 < n → t k ≤ t (k+1))
    (ha : ∀ k, k+1 < n → pos k ≠ pos (k+1)) : n ≤ d := by
  have hdec : ∀ k, k+1 < n → ix (k+1) < ix k := by
    intro k hk
    exact opposite_witness_order x y d hx hy (ix k) (ix (k+1)) (hb (k+1) hk)
      (t k) (t (k+1)) (pos k) (pos (k+1)) (ht k hk) (ha k hk)
      (hw k (by omega)) (hw (k+1) hk)
  have hchain : ∀ k, k < n → ix k + k ≤ ix 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      have hp := ih (by omega)
      have hn := hdec k hk
      omega
  by_cases hn : n=0
  · omega
  · have h1 := hchain (n-1) (by omega)
    have h2 := hb 0 (by omega)
    omega

end Ordered

section Ring
variable {R : Type} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

/-- If a finite sum is positive, a summand is positive (and likewise for
    negative sums). This supplies witnesses without any integrality of counts. -/
theorem positive_witness (xs : List R) (h : 0 < xs.sum) : ∃ a ∈ xs, 0 < a := by
  induction xs with
  | nil => simp at h; grind
  | cons a as ih =>
    by_cases ha : 0 < a
    · exact ⟨a, by simp, ha⟩
    · have hs : 0 < as.sum := by simp only [List.sum_cons] at h; grind
      obtain ⟨b,hb,hp⟩ := ih hs
      exact ⟨b,by simp [hb],hp⟩

theorem negative_witness (xs : List R) (h : xs.sum < 0) : ∃ a ∈ xs, a < 0 := by
  induction xs with
  | nil => simp at h; grind
  | cons a as ih =>
    by_cases ha : a < 0
    · exact ⟨a, by simp, ha⟩
    · have hs : as.sum < 0 := by simp only [List.sum_cons] at h; grind
      obtain ⟨b,hb,hp⟩ := ih hs
      exact ⟨b,by simp [hb],hp⟩

/-- The prefix cluster has at most one negative and one positive sign block:
    below the common reference location its cumulative contribution is
    actual-total, at or above it actual. -/
theorem cluster_sign (actual total : R) (h0 : 0 ≤ actual)
    (h1 : actual ≤ total) (below : Bool) :
    (below = true → actual - (if below then total else 0) ≤ 0) ∧
    (below = false → 0 ≤ actual - (if below then total else 0)) := by
  cases below <;> simp_all <;> grind
end Ring

#print axioms opposite_witness_order
#print axioms alternating_samples_bound
#print axioms positive_witness
#print axioms negative_witness
#print axioms cluster_sign
end Gulati41
