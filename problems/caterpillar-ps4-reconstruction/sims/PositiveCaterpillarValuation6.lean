import Std
def excess (c : Nat) : Nat := if c < 2 then 0 else c - 1
theorem excess_le (c : Nat) : excess c ≤ c := by
  unfold excess
  split <;> omega
theorem one_add_excess_eq (c : Nat) (h : 0 < c) : 1 + excess c = c := by
  unfold excess
  split <;> omega
theorem excess_sum_le (ys : List Nat) : (ys.map excess).sum ≤ ys.sum := by
  induction ys with
  | nil => simp
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (excess_le a) ih
theorem positive_sum_eq (ys : List Nat) (hpos : ∀ y ∈ ys, 0 < y) :
    ys.length + (ys.map excess).sum = ys.sum := by
  induction ys with
  | nil => simp
  | cons a as ih =>
    have ha : 0 < a := hpos a (by simp)
    have ht : ∀ y ∈ as, 0 < y := by
      intro y hy
      exact hpos y (by simp [hy])
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    have hone := one_add_excess_eq a ha
    have htail := ih ht
    omega
theorem block_bound (x : Nat) (ys : List Nat)
    (hne : ys ≠ []) (hneigh : ∀ y ∈ ys, y ≠ x) :
    1 + excess x + (ys.map excess).sum ≤ x + ys.sum := by
  by_cases hx : x = 0
  · subst x
    have hpos : ∀ y ∈ ys, 0 < y := by
      intro y hy
      have hne0 := hneigh y hy
      omega
    have hsum := positive_sum_eq ys hpos
    have hlen : 1 ≤ ys.length := by
      cases ys with
      | nil => contradiction
      | cons a as => simp
    have hz : excess 0 = 0 := by simp [excess]
    rw [hz, Nat.zero_add]
    change 1 + (ys.map excess).sum ≤ ys.sum
    omega
  · have hxpos : 0 < x := by omega
    rw [one_add_excess_eq x hxpos]
    exact Nat.add_le_add_left (excess_sum_le ys) x
theorem excess_mem_le_sum (ys : List Nat) (c : Nat) (h : c ∈ ys) :
    excess c ≤ (ys.map excess).sum := by
  induction ys with
  | nil => simp at h
  | cons a as ih =>
    simp only [List.mem_cons] at h
    simp only [List.map_cons, List.sum_cons]
    rcases h with rfl | htail
    · exact Nat.le_add_right _ _
    · exact Nat.le_trans (ih htail) (Nat.le_add_left _ _)
theorem excess_sum_ge_three (ys : List Nat) (h2 : 2 ∈ ys) (h3 : 3 ∈ ys) :
    3 ≤ (ys.map excess).sum := by
  induction ys with
  | nil => simp at h2
  | cons a as ih =>
    simp only [List.mem_cons] at h2 h3
    simp only [List.map_cons, List.sum_cons]
    by_cases ha2 : a = 2
    · subst a
      have h3tail : 3 ∈ as := by
        rcases h3 with h | h
        · omega
        · exact h
      have he := excess_mem_le_sum as 3 h3tail
      simp [excess] at he
      simp [excess]
      omega
    · by_cases ha3 : a = 3
      · subst a
        have h2tail : 2 ∈ as := by
          rcases h2 with h | h
          · omega
          · exact h
        have he := excess_mem_le_sum as 2 h2tail
        simp [excess] at he
        simp [excess]
        omega
      · have h2tail : 2 ∈ as := by
          rcases h2 with h | h
          · omega
          · exact h
        have h3tail : 3 ∈ as := by
          rcases h3 with h | h
          · omega
          · exact h
        have ht := ih h2tail h3tail
        have he : 0 ≤ excess a := Nat.zero_le _
        omega
theorem blocks_lower_bound (bs : List (List Nat))
    (hgood : ∀ b ∈ bs, ∃ x ys, b = x :: ys ∧ ys ≠ [] ∧ ∀ y ∈ ys, y ≠ x) :
    bs.length + (bs.flatten.map excess).sum ≤ bs.flatten.sum := by
  induction bs with
  | nil => simp
  | cons b rest ih =>
    have hb := hgood b (by simp)
    obtain ⟨x, ys, rfl, hne, hneigh⟩ := hb
    have htail : ∀ b ∈ rest, ∃ x ys, b = x :: ys ∧ ys ≠ [] ∧ ∀ y ∈ ys, y ≠ x := by
      intro b hb'
      exact hgood b (by simp [hb'])
    have hblock := block_bound x ys hne hneigh
    have hrest := ih htail
    simp only [List.length_cons, List.flatten_cons, List.map_append, List.sum_append,
      List.map_cons, List.sum_cons]
    omega
theorem positive_caterpillar_weight_lower_bound (bs : List (List Nat))
    (hgood : ∀ b ∈ bs, ∃ x ys, b = x :: ys ∧ ys ≠ [] ∧ ∀ y ∈ ys, y ≠ x)
    (h2 : 2 ∈ bs.flatten) (h3 : 3 ∈ bs.flatten) :
    bs.length + 3 ≤ bs.flatten.sum := by
  have h := blocks_lower_bound bs hgood
  have e := excess_sum_ge_three bs.flatten h2 h3
  omega
#print axioms positive_caterpillar_weight_lower_bound
