import Std

set_option warningAsError true

namespace JandhyalaSort89

/-- Paired strict inequalities imply a comparison of threshold counts. -/
theorem paired_counts (xs ys : List Nat) (v : Nat)
    (hl : ys.length ≤ xs.length)
    (hp : ∀ i (hi : i < ys.length), xs[i]'(by omega) < ys[i]) :
    ys.countP (fun y => decide (y ≤ v)) ≤ xs.countP (fun x => decide (x < v)) := by
  induction ys generalizing xs with
  | nil => simp
  | cons y ys ih =>
    cases xs with
    | nil => simp at hl
    | cons x xs =>
      have hlen : ys.length ≤ xs.length := by simpa using hl
      have hxy : x < y := by
        have h := hp 0 (by simp)
        change x < y at h
        exact h
      have htail : ∀ i (hi : i < ys.length), xs[i]'(by omega) < ys[i] := by
        intro i hi
        have h := hp (i+1) (by simpa using hi)
        change xs[i] < ys[i] at h
        exact h
      have hrec := ih xs hlen htail
      simp only [List.countP_cons, decide_eq_true_eq]
      split <;> split <;> omega

/-- A nondecreasing list has at least k+1 entries at most its kth entry. -/
theorem sorted_le_count (ys : List Nat) (hy : ys.Pairwise (· ≤ ·))
    (k : Nat) (hk : k < ys.length) :
    k+1 ≤ ys.countP (fun y => decide (y ≤ ys[k])) := by
  let p : Nat → Bool := fun y => decide (y ≤ ys[k])
  have htake : (ys.take (k+1)).countP p = (ys.take (k+1)).length := by
    apply List.countP_eq_length.mpr
    intro a ha
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp ha
    have hi0 : i < ys.length := by rw [List.length_take] at hi; omega
    have hik : i ≤ k := by rw [List.length_take] at hi; omega
    rw [List.getElem_take] at he
    have hv : ys[i] ≤ ys[k] := by
      by_cases h : i=k
      · subst i; exact Nat.le_refl _
      · exact List.pairwise_iff_getElem.mp hy i k hi0 hk (by omega)
    simp [p, ←he, hv]
  have hl : (ys.take (k+1)).length = k+1 := by rw [List.length_take]; omega
  have hsplit := congrArg (List.countP p) (List.take_append_drop (k+1) ys)
  rw [List.countP_append, htake, hl] at hsplit
  change k+1 ≤ ys.countP p
  omega

/-- A nondecreasing list has at most k entries strictly below its kth entry. -/
theorem sorted_lt_count (xs : List Nat) (hx : xs.Pairwise (· ≤ ·))
    (k : Nat) (hk : k < xs.length) :
    xs.countP (fun x => decide (x < xs[k])) ≤ k := by
  let p : Nat → Bool := fun x => decide (x < xs[k])
  have hdrop : (xs.drop k).countP p = 0 := by
    apply List.countP_eq_zero.mpr
    intro a ha
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp ha
    have hi0 : k+i < xs.length := by rw [List.length_drop] at hi; omega
    rw [List.getElem_drop] at he
    have hv : xs[k] ≤ xs[k+i] := by
      by_cases h : i=0
      · subst i; simp
      · exact List.pairwise_iff_getElem.mp hx k (k+i) hk hi0 (by omega)
    simp [p, ←he, Nat.not_lt_of_ge hv]
  have htake : (xs.take k).countP p ≤ k := by
    have hh : (xs.take k).countP p ≤ (xs.take k).length := List.countP_le_length
    rw [List.length_take] at hh
    omega
  have hsplit := congrArg (List.countP p) (List.take_append_drop k xs)
  rw [List.countP_append, hdrop] at hsplit
  change xs.countP p ≤ k
  omega

/-- The order-statistic sorting lemma with the exact unequal-row-length
    hypothesis from the reviewed semistandard construction. -/
theorem sorting_preserves_columns (xs ys sx sy : List Nat)
    (hl : ys.length ≤ xs.length)
    (hp : ∀ i (hi : i < ys.length), xs[i]'(by omega) < ys[i])
    (px : sx.Perm xs) (py : sy.Perm ys)
    (hx : sx.Pairwise (· ≤ ·)) (hy : sy.Pairwise (· ≤ ·))
    (k : Nat) (hk : k < sy.length) :
    sx[k]'(by have h1 := px.length_eq; have h2 := py.length_eq; omega) < sy[k] := by
  have h1 := px.length_eq
  have h2 := py.length_eq
  have hkx : k < sx.length := by omega
  have hc := paired_counts xs ys sy[k] hl hp
  rw [← py.countP_eq, ← px.countP_eq] at hc
  have hlo := sorted_le_count sy hy k hk
  have hhi := sorted_lt_count sx hx k hkx
  by_cases hh : sx[k] < sy[k]
  · exact hh
  · have hge : sy[k] ≤ sx[k] := by omega
    have count_mono : ∀ l : List Nat, l.countP (fun x => decide (x < sy[k])) ≤ l.countP (fun x => decide (x < sx[k])) := by
      intro l
      induction l with
      | nil => simp
      | cons a l ih =>
        simp only [List.countP_cons, decide_eq_true_eq]
        split <;> split <;> omega
    have hcm := count_mono sx
    omega

end JandhyalaSort89

#print axioms JandhyalaSort89.paired_counts
#print axioms JandhyalaSort89.sorted_le_count
#print axioms JandhyalaSort89.sorted_lt_count
#print axioms JandhyalaSort89.sorting_preserves_columns
