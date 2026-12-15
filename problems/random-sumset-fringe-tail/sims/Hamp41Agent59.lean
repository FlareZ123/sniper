import Std

namespace Hamp41Agent59

-- A linear combination vanishes outside the union of the supports.
def linComb (rows : List (Nat × (Nat → Int))) (i : Nat) : Int :=
  (rows.map (fun p => (p.1 : Int) * p.2 i)).sum

theorem union_support (rows : List (Nat × (Nat → Int))) (i : Nat)
    (h : ∀ p ∈ rows, p.2 i = 0) : linComb rows i = 0 := by
  induction rows with
  | nil => rfl
  | cons p rows ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ rows, q.2 i = 0 := by
      intro q hq
      exact h q (by simp [hq])
    simp [linComb, hp, show (rows.map (fun q => (q.1 : Int) * q.2 i)).sum = 0 from ih ht]

-- Signed coefficients version: the union-of-support fact for rational
-- row spaces is the same coordinatewise zero argument.
def signedComb (rows : List (Int × (Nat → Int))) (i : Nat) : Int :=
  (rows.map (fun p => p.1 * p.2 i)).sum

theorem signed_union_support (rows : List (Int × (Nat → Int))) (i : Nat)
    (h : ∀ p ∈ rows, p.2 i = 0) : signedComb rows i = 0 := by
  induction rows with
  | nil => rfl
  | cons p rows ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ rows, q.2 i = 0 := by
      intro q hq
      exact h q (by simp [hq])
    simp [signedComb, hp, show (rows.map (fun q => q.1 * q.2 i)).sum = 0 from ih ht]

-- A combination with two nonzero coefficients retains both disjoint supports.
theorem disjoint_support_left (u v : Nat → Int) (a b : Int) (i : Nat)
    (ha : a ≠ 0) (hu : u i ≠ 0) (hv : v i = 0) :
    a * u i + b * v i ≠ 0 := by
  simpa [hv] using Int.mul_ne_zero ha hu

theorem disjoint_support_right (u v : Nat → Int) (a b : Int) (i : Nat)
    (hb : b ≠ 0) (hv : v i ≠ 0) (hu : u i = 0) :
    a * u i + b * v i ≠ 0 := by
  simpa [hu] using Int.mul_ne_zero hb hv

-- Concatenation is an upper bound on the size of the union of row supports.
def supportBudget (ss : List (List Nat)) : Nat := ss.flatten.length

theorem support_budget (ss : List (List Nat))
    (h : ∀ s ∈ ss, s.length ≤ 4) : supportBudget ss ≤ 4 * ss.length := by
  induction ss with
  | nil => simp [supportBudget]
  | cons s ss ih =>
    have hs := h s (by simp)
    have ht : ∀ t ∈ ss, t.length ≤ 4 := by
      intro t ht
      exact h t (by simp [ht])
    have hr := ih ht
    simp only [supportBudget, List.flatten_cons, List.length_append, List.length_cons] at *
    omega

theorem rank_three_budget (ss : List (List Nat)) (h : ∀ s ∈ ss, s.length ≤ 4)
    (hr : ss.length ≤ 3) : supportBudget ss ≤ 12 := by
  have := support_budget ss h
  omega

-- A parallelogram equation forces the two cross-edge coincidences.
theorem parallelogram_collisions (a b c d : Int) (h : a+b=c+d) :
    a-c=d-b ∧ a-d=c-b := by omega
theorem ap_collision (a b c : Int) (h : a+c=2*b) : a-b=b-c := by omega

-- In sorted order, one equal-sum relation is precisely equal outer gaps.
theorem sorted_parallelogram (a b c d : Int) (hab : a<b) (hbc : b<c)
    (_hcd : c<d) (h : a+d=b+c) :
    b-a=d-c ∧ c-a=d-b ∧ 0 < b-a ∧ 0 < c-b := by omega

theorem four_distinct_distances (x y : Int) (hx : 0<x) (hy : 0<y) (_hne : x≠y) :
    x ≠ x+y ∧ x ≠ 2*x+y ∧ y ≠ x+y ∧ y ≠ 2*x+y ∧ x+y ≠ 2*x+y := by omega

-- Number of lost positive distance classes internal to <=12 labels.
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n+n

theorem tri_mono (a b : Nat) (h : a ≤ b) : tri a ≤ tri b := by
  induction b with
  | zero =>
    have he : a=0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases hab : a ≤ b
    · have h' := ih hab
      simp [tri]
      omega
    · have : a=b+1 := by omega
      subst a
      exact Nat.le_refl _

theorem support_deficit_bound (u : Nat) (hu : u ≤ 12) : tri (u-1) ≤ 55 := by
  have h : u-1 ≤ 11 := by omega
  have hh := tri_mono (u-1) 11 h
  have hn : tri 11 = 55 := by decide +kernel
  omega

theorem rank_three_excluded (m : Nat) (hm : 57 ≤ m) : 55 < m+3 := by omega

-- Check the universal strict leading-coefficient inequality after clearing
-- binomial ratios and denominators: m=57+x.
theorem leading_coefficient (x : Nat) :
    30*(x+51) + 10920 < 5*(x+51)*(x+50) := by
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem all_m_leading_coefficient (m : Nat) (hm : 57 ≤ m) :
    30*(m-6)+10920 < 5*(m-6)*(m-7) := by
  have h := leading_coefficient (m-57)
  have he : m-57+51=m-6 := by omega
  have hf : m-57+50=m-7 := by omega
  rw [he,hf] at h
  exact h

-- Combinatorial constants: unordered primitive rows on 6 labels and
-- disjoint relation pairs on 7 or 8 labels.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem relation_constants : 3*(choose 6 3 + choose 6 4) = 105 ∧
    choose 105 2 = 5460 ∧ choose 7 3*9=315 ∧ choose 8 4*9=630 := by decide +kernel

theorem lower_constant : 4*(choose 8 4*9/2) = 9*140 := by decide +kernel
theorem upper_constant : choose 7 3*9=3*105 := by decide +kernel

-- The nontriangular cardinality is strictly between consecutive predicted
-- ones for every m>=57, expressed with m=57+x to avoid truncated subtraction.
theorem not_triangular_plus_three (x : Nat) :
    (x+56)*(x+55)+3 < (x+57)*(x+56)-5 ∧
    (x+57)*(x+56)-5 < (x+57)*(x+56)+3 := by
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem first_counterexample : (57:Nat)*56-5 = 3187 := by decide +kernel

#print axioms union_support
#print axioms signed_union_support
#print axioms disjoint_support_left
#print axioms disjoint_support_right
#print axioms support_budget
#print axioms rank_three_budget
#print axioms parallelogram_collisions
#print axioms ap_collision
#print axioms sorted_parallelogram
#print axioms four_distinct_distances
#print axioms tri_mono
#print axioms support_deficit_bound
#print axioms rank_three_excluded
#print axioms leading_coefficient
#print axioms all_m_leading_coefficient
#print axioms relation_constants
#print axioms lower_constant
#print axioms upper_constant
#print axioms not_triangular_plus_three
#print axioms first_counterexample

end Hamp41Agent59
