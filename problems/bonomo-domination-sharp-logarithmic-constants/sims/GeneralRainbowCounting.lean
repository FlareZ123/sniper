import Std
namespace GeneralRainbowCounting

def missingCount (k : Nat) (missing : Fin k → Bool) : Nat :=
  ((List.finRange k).map (fun c => if missing c then 1 else 0)).sum

def twinWeight (k : Nat) (weight : Fin k → Nat) : Nat :=
  ((List.finRange k).map weight).sum

theorem list_sum_le_const_mul {α : Type} (l : List α) (w : α → Nat) (k : Nat)
    (h : ∀ a ∈ l, w a ≤ k) : (l.map w).sum ≤ k * l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ht := ih (fun b hb => h b (by simp [hb]))
    have ha := h a (by simp)
    simp [Nat.mul_add]
    omega

theorem list_length_le_sum {α : Type} (l : List α) (w : α → Nat)
    (h : ∀ a ∈ l, 1 ≤ w a) : l.length ≤ (l.map w).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ht := ih (fun b hb => h b (by simp [hb]))
    have ha := h a (by simp)
    simp
    omega

/-- If an element misses at least one of k colours, and every one of its k
    independent twins must then be nonempty, the total number of missing
    colours is paid for by the combined twin-label weight. -/
theorem missing_colors_le_twin_weight {k : Nat}
    (missing : Fin k → Bool) (weight : Fin k → Nat)
    (h : (∃ c, missing c = true) → ∀ b, 1 ≤ weight b) :
    missingCount k missing ≤ twinWeight k weight := by
  by_cases hm : ∃ c, missing c = true
  · have hmiss : missingCount k missing ≤ k := by
      unfold missingCount
      have hh : ∀ c ∈ List.finRange k, (if missing c then 1 else 0) ≤ 1 := by
        intro c _
        split <;> omega
      have hs := list_sum_le_const_mul (List.finRange k)
        (fun c => if missing c then 1 else 0) 1 hh
      simpa using hs
    have htwins : k ≤ twinWeight k weight := by
      unfold twinWeight
      have hh : ∀ b ∈ List.finRange k, 1 ≤ weight b := by
        intro b _
        exact h hm b
      have hs := list_length_le_sum (List.finRange k) weight hh
      simpa using hs
    omega
  · have hzero : ∀ c, missing c = false := by
      intro c
      cases hc : missing c with
      | false => rfl
      | true => exact False.elim (hm ⟨c,hc⟩)
    simp [missingCount, hzero, twinWeight]

#print axioms missing_colors_le_twin_weight
end GeneralRainbowCounting
