import Std

/-! Exact integer cancellation of negative nonedge entries by positive sums
of primitive-relation outer products. The fan geometry establishes the
triangular hypotheses in the companion manuscript. No numerical SDP. -/
namespace ToricTriangularCancellation

abbrev Row := Nat → Int
abbrev Certificate := List (Nat × Int)

/-- Process the largest remaining defect first. Indices run in increasing
    strict support-function defect (arbitrary order among ties). -/
def cancel (v : Nat → Row) : Nat → Row → Certificate
  | 0, _ => []
  | n+1, a =>
    let c := -a n
    (n,c) :: cancel v n (fun j => a j + c * v n j)

def value (v : Nat → Row) (L : Certificate) (j : Nat) : Int :=
  (L.map fun p => p.2 * v p.1 j).sum

private theorem sum_map_zero {α : Type} (L : List α) (f : α → Int)
    (h : ∀ p ∈ L, f p = 0) : (L.map f).sum = 0 := by
  induction L with
  | nil => rfl
  | cons p L ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ L, f q = 0 := by
      intro q hq
      exact h q (by simp [hq])
    simp [hp, ih ht]

/-- A unit diagonal, nonpositive entries below the diagonal and zeros above
    suffice for constructive integral cancellation of every nonpositive row.
    The output records only nonnegative coefficients at valid indices. -/
theorem cancel_valid (v : Nat → Row)
    (diag : ∀ i, v i i = 1)
    (earlier : ∀ i j, j < i → v i j ≤ 0)
    (later : ∀ i j, i < j → v i j = 0)
    (n : Nat) (a : Row) (ha : ∀ j, j < n → a j ≤ 0) :
    (∀ p ∈ cancel v n a, p.1 < n ∧ 0 ≤ p.2) ∧
      (∀ j, j < n → a j + value v (cancel v n a) j = 0) := by
  induction n generalizing a with
  | zero => simp [cancel]
  | succ n ih =>
    let c := -a n
    let b : Row := fun j => a j + c * v n j
    have hc : 0 ≤ c := Int.neg_nonneg_of_nonpos (ha n (by omega))
    have hb : ∀ j, j < n → b j ≤ 0 := by
      intro j hj
      exact Int.add_nonpos (ha j (by omega))
        (Int.mul_nonpos_of_nonneg_of_nonpos hc (earlier n j hj))
    obtain ⟨hm, hz⟩ := ih b hb
    change (∀ p ∈ (n,c) :: cancel v n b, p.1 < n+1 ∧ 0 ≤ p.2) ∧ _
    constructor
    · intro p hp
      rcases List.mem_cons.mp hp with he | ht
      · subst p
        exact ⟨by omega, hc⟩
      · exact ⟨by have := (hm p ht).1; omega, (hm p ht).2⟩
    · intro j hj
      change a j + value v ((n,c) :: cancel v n b) j = 0
      unfold value
      simp only [List.map_cons, List.sum_cons]
      by_cases h : j < n
      · have hh := hz j h
        unfold value at hh
        change (a j + c * v n j) + ((cancel v n b).map fun p => p.2 * v p.1 j).sum = 0 at hh
        omega
      · have he : j = n := by omega
        subst j
        have hs : ((cancel v n b).map fun p => p.2 * v p.1 n).sum = 0 :=
          sum_map_zero _ _ (by
            intro p hp
            rw [later p.1 n (hm p hp).1, Int.mul_zero])
        rw [hs, diag, Int.mul_one]
        unfold c
        omega

/-- Positive and negative supports being cliques implies every forbidden
    pair has product <= 0. This is the exact starting condition. -/
theorem missing_pair_nonpos (a b : Int)
    (hp : ¬ (0 < a ∧ 0 < b)) (hn : ¬ (a < 0 ∧ b < 0)) : a*b ≤ 0 := by
  by_cases ha : 0 ≤ a
  · by_cases hb : b ≤ 0
    · exact Int.mul_nonpos_of_nonneg_of_nonpos ha hb
    · have hzero : a = 0 := by omega
      simp [hzero]
  · have hb : 0 ≤ b := by omega
    exact Int.mul_nonpos_of_nonpos_of_nonneg (by omega) hb

private theorem sum_map_nonneg {α : Type} (L : List α) (f : α → Int)
    (h : ∀ p ∈ L, 0 ≤ f p) : 0 ≤ (L.map f).sum := by
  induction L with
  | nil => simp
  | cons p L ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ L, 0 ≤ f q := by
      intro q hq
      exact h q (by simp [hq])
    simp only [List.map_cons, List.sum_cons]
    exact Int.add_nonneg hp (ih ht)

private theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

private theorem square_pos (x : Int) (hx : x ≠ 0) : 0 < x*x := by
  by_cases h : 0 < x
  · exact Int.mul_pos h h
  · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)

/-- The resulting quadratic form is a sum of squares with nonnegative
    integer coefficients; at a point where the initial square is nonzero,
    it is strictly positive, so cancellation does not erase the witness.
    Here x and y encode evaluations of the constituent linear forms. -/
theorem gram_nonnegative (L : Certificate) (h : ∀ p ∈ L, 0 ≤ p.2)
    (x : Int) (y : Nat → Int) :
    0 ≤ x*x + (L.map fun p => p.2 * (y p.1 * y p.1)).sum := by
  apply Int.add_nonneg (square_nonneg x)
  apply sum_map_nonneg
  intro p hp
  exact Int.mul_nonneg (h p hp) (square_nonneg (y p.1))

theorem gram_strict (L : Certificate) (h : ∀ p ∈ L, 0 ≤ p.2)
    (x : Int) (hx : x ≠ 0) (y : Nat → Int) :
    0 < x*x + (L.map fun p => p.2 * (y p.1 * y p.1)).sum := by
  have hs : 0 ≤ (L.map fun p => p.2 * (y p.1 * y p.1)).sum := by
    apply sum_map_nonneg
    intro p hp
    exact Int.mul_nonneg (h p hp) (square_nonneg (y p.1))
  have hxpos : 0 < x*x := square_pos x hx
  omega

end ToricTriangularCancellation
#print axioms ToricTriangularCancellation.cancel_valid
#print axioms ToricTriangularCancellation.missing_pair_nonpos
#print axioms ToricTriangularCancellation.gram_nonnegative
#print axioms ToricTriangularCancellation.gram_strict
