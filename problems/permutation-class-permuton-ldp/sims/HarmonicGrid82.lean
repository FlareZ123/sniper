import Std

/-! Finite certificate for the harmonic rectangular-grid LDP.
    Rows/columns use 1-based positions, cuts are the number of entries below/left.
    The analytic Stirling, concentration, and LDP arguments are in the manuscript. -/
namespace HarmonicGrid82

def cross (u v t : Nat) : Prop := u ≤ t ∧ t < v

def col (a b x : Nat) : Nat := if x ≤ a then 0 else if x ≤ b then 1 else 2

def row (c y : Nat) : Nat := if y ≤ c then 0 else 1

def Valid (p : Nat → Nat) (n a b c : Nat) : Prop :=
  ∀ i j, 1 ≤ i → i < j → j ≤ n →
    col a b i = col a b j → row c (p i) = row c (p j) → p i < p j

def Sep (a b c x y lo hi : Nat) : Prop :=
  cross x y a ∨ cross x y b ∨ cross lo hi c

theorem col_eq_if_not_cross (a b x y : Nat) (hxy : x < y)
    (ha : ¬ cross x y a) (hb : ¬ cross x y b) : col a b x = col a b y := by
  unfold cross at *
  unfold col
  by_cases hxa : x ≤ a
  · have hya : y ≤ a := by omega
    simp [hxa, hya]
  · have hya : ¬ y ≤ a := by omega
    by_cases hxb : x ≤ b
    · have hyb : y ≤ b := by omega
      simp [hxa, hya, hxb, hyb]
    · have hyb : ¬ y ≤ b := by omega
      simp [hxa, hya, hxb, hyb]

theorem row_eq_if_not_cross (c lo hi : Nat) (h : lo < hi)
    (hc : ¬ cross lo hi c) : row c hi = row c lo := by
  unfold cross at hc
  unfold row
  by_cases h1 : hi ≤ c
  · have h2 : lo ≤ c := by omega
    simp [h1, h2]
  · have h2 : ¬ lo ≤ c := by omega
    simp [h1, h2]

/-- Every inversion must be split by one of the three grid cuts. -/
theorem inversion_separated (p : Nat → Nat) (n a b c x y : Nat)
    (hv : Valid p n a b c) (hx : 1 ≤ x) (hxy : x < y) (hy : y ≤ n)
    (hinv : p y < p x) : Sep a b c x y (p y) (p x) := by
  unfold Sep
  by_cases ha : cross x y a
  · exact Or.inl ha
  by_cases hb : cross x y b
  · exact Or.inr (Or.inl hb)
  by_cases hc : cross (p y) (p x) c
  · exact Or.inr (Or.inr hc)
  have h := hv x y hx hxy hy (col_eq_if_not_cross a b x y hxy ha hb)
    (row_eq_if_not_cross c (p y) (p x) hinv hc)
  omega

/-- An original column boundary has one nearby inversion from each row.
    Their value intervals are disjoint, so a nearby alternative x cut is necessary. -/
theorem force_column_cut (a b c t x1 y1 lo1 hi1 x2 y2 lo2 hi2 : Nat)
    (hx1 : t ≤ x1 + 1) (hy1 : y1 ≤ t + 2)
    (hx2 : t ≤ x2 + 1) (hy2 : y2 ≤ t + 2)
    (disj : hi1 ≤ lo2)
    (s1 : Sep a b c x1 y1 lo1 hi1) (s2 : Sep a b c x2 y2 lo2 hi2) :
    (t ≤ a + 1 ∧ a ≤ t + 1) ∨ (t ≤ b + 1 ∧ b ≤ t + 1) := by
  unfold Sep cross at *
  rcases s1 with h | h | h <;> rcases s2 with k | k | k <;> omega

/-- Three nearby-row-boundary inversions in disjoint columns force a nearby
    alternative y cut, since two alternative x cuts cannot split all three. -/
theorem force_row_cut (a b c t x1 y1 lo1 hi1 x2 y2 lo2 hi2 x3 y3 lo3 hi3 : Nat)
    (h12 : y1 ≤ x2) (h23 : y2 ≤ x3) (h22 : x2 < y2)
    (hl1 : t ≤ lo1 + 2) (hh1 : hi1 ≤ t + 3)
    (hl2 : t ≤ lo2 + 2) (hh2 : hi2 ≤ t + 3)
    (hl3 : t ≤ lo3 + 2) (hh3 : hi3 ≤ t + 3)
    (s1 : Sep a b c x1 y1 lo1 hi1)
    (s2 : Sep a b c x2 y2 lo2 hi2)
    (s3 : Sep a b c x3 y3 lo3 hi3) : t ≤ c + 2 ∧ c ≤ t + 2 := by
  unfold Sep cross at *
  rcases s1 with h | h | h <;> rcases s2 with k | k | k <;>
    rcases s3 with l | l | l <;> omega

/-- Two well-separated original column boundaries consume both alternative
    column cuts in their correct order, even when empty strips are permitted. -/
theorem ordered_column_box (a b s t : Nat) (hab : a ≤ b) (hst : s + 2 < t)
    (hs : (s ≤ a + 1 ∧ a ≤ s + 1) ∨ (s ≤ b + 1 ∧ b ≤ s + 1))
    (ht : (t ≤ a + 1 ∧ a ≤ t + 1) ∨ (t ≤ b + 1 ∧ b ≤ t + 1)) :
    (s ≤ a + 1 ∧ a ≤ s + 1) ∧ (t ≤ b + 1 ∧ b ≤ t + 1) := by
  rcases hs with h | h <;> rcases ht with k | k <;> omega

def Near (a b c s t u : Nat) : Prop :=
  (s ≤ a + 1 ∧ a ≤ s + 1) ∧ (t ≤ b + 1 ∧ b ≤ t + 1) ∧
  (u ≤ c + 2 ∧ c ≤ u + 2)

def code (a b c s t u : Nat) : Nat := (a + 1 - s) * 15 + (b + 1 - t) * 5 + (c + 2 - u)

/-- Each permissible alternative gridding is assigned one of 45 integers. -/
theorem code_lt_45 (a b c s t u : Nat) (h : Near a b c s t u) : code a b c s t u < 45 := by
  unfold Near at h
  unfold code
  omega

theorem code_inj (a b c a' b' c' s t u : Nat)
    (h : Near a b c s t u) (h' : Near a' b' c' s t u)
    (heq : code a b c s t u = code a' b' c' s t u) : a = a' ∧ b = b' ∧ c = c' := by
  unfold Near at h h'
  unfold code at heq
  omega

/-- The marked permutations are direct-sum indecomposable: an inversion
    between their first and last entries crosses every proper sum cut. -/
theorem endpoint_inversion_no_sum_cut (p : Nat → Nat) (n t : Nat)
    (h1 : 1 ≤ t) (h2 : t < n) (hinv : p n < p 1)
    (left : ∀ i, 1 ≤ i → i ≤ t → p i ≤ t)
    (right : ∀ i, t < i → i ≤ n → t < p i) : False := by
  have h := left 1 (by decide) h1
  have k := right n h2 (by omega)
  omega

/-- Arbitrary ordered disjoint inversion intervals require at least one cut
    per interval. This is the general rectangular-grid marker pigeonhole. -/
theorem disjoint_intervals_need_cuts (intervals : List (Nat × Nat)) (cuts : List Nat)
    (sep : intervals.Pairwise (fun i j => i.2 ≤ j.1))
    (cover : ∀ i ∈ intervals, ∃ t ∈ cuts, cross i.1 i.2 t) :
    intervals.length ≤ cuts.length := by
  induction intervals generalizing cuts with
  | nil => simp
  | cons i rest ih =>
    obtain ⟨t, hmem, hhit⟩ := cover i (by simp)
    have hp := List.pairwise_cons.mp sep
    have hc : ∀ j ∈ rest, ∃ u ∈ cuts.erase t, cross j.1 j.2 u := by
      intro j hj
      obtain ⟨u, hum, huh⟩ := cover j (List.mem_cons_of_mem _ hj)
      have hsep := hp.1 j hj
      have hne : u ≠ t := by
        intro e
        unfold cross at hhit huh
        omega
      exact ⟨u, (List.mem_erase_of_ne hne).2 hum, huh⟩
    have hh := ih (cuts.erase t) hp.2 hc
    have hl := List.length_erase_of_mem hmem
    have hpos : 0 < cuts.length := List.length_pos_of_mem hmem
    simp only [List.length_cons]
    omega

/-- If every inversion at a particular original boundary lies within the
    same cut window in x, and the y intervals are disjoint, fewer y cuts
    than intervals force a cut in that x window. -/
theorem disjoint_markers_force_cut (intervals : List (Nat × Nat)) (xcuts ycuts : List Nat)
    (lo hi : Nat) (sep : intervals.Pairwise (fun i j => i.2 ≤ j.1))
    (short : ycuts.length < intervals.length)
    (cover : ∀ i ∈ intervals,
      (∃ x ∈ xcuts, lo ≤ x ∧ x ≤ hi) ∨ ∃ y ∈ ycuts, cross i.1 i.2 y) :
    ∃ x ∈ xcuts, lo ≤ x ∧ x ≤ hi := by
  classical
  by_cases hn : ∃ x ∈ xcuts, lo ≤ x ∧ x ≤ hi
  · exact hn
  · exfalso
    have hcov : ∀ i ∈ intervals, ∃ y ∈ ycuts, cross i.1 i.2 y := by
      intro i hi'
      rcases cover i hi' with h | h
      · exact False.elim (hn h)
      · exact h
    have h := disjoint_intervals_need_cuts intervals ycuts sep hcov
    omega

#print axioms col_eq_if_not_cross
#print axioms row_eq_if_not_cross
#print axioms inversion_separated
#print axioms force_column_cut
#print axioms force_row_cut
#print axioms ordered_column_box
#print axioms code_lt_45
#print axioms code_inj
#print axioms endpoint_inversion_no_sum_cut
#print axioms disjoint_intervals_need_cuts
#print axioms disjoint_markers_force_cut
end HarmonicGrid82
