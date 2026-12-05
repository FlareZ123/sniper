import Std

namespace WeakCappedAgent57

def Weak (M : Nat → Nat → Bool) : Prop :=
  ∀ i j k l, i < j → k < l → M i k = true → M j l = true →
    M i l = true ∨ M j k = true

def state (M : Nat → Nat → Bool) (i j : Nat) : Nat → Bool
  | 0 => false
  | t+1 => if M i t = M j t then state M i j t else M i t

theorem true_has_forward (M : Nat → Nat → Bool) (i j t : Nat)
    (h : state M i j t = true) :
    ∃ k, k < t ∧ M i k = true ∧ M j k = false := by
  induction t with
  | zero => simp [state] at h
  | succ t ih =>
    by_cases he : M i t = M j t
    · have hp : state M i j t = true := by simpa [state, he] using h
      obtain ⟨k, hk, hi, hj⟩ := ih hp
      exact ⟨k, by omega, hi, hj⟩
    · have hi : M i t = true := by simpa [state, he] using h
      have hj : M j t = false := by
        cases hbj : M j t <;> simp_all
      exact ⟨t, by omega, hi, hj⟩

theorem forward_no_later_backward (M : Nat → Nat → Bool) (hW : Weak M)
    {i j k l : Nat} (hij : i < j) (hkl : k < l)
    (hi : M i k = true) (hj : M j k = false) :
    ¬ (M i l = false ∧ M j l = true) := by
  intro ⟨hil, hjl⟩
  rcases hW i j k l hij hkl hi hjl with h | h <;> simp_all

theorem state_step_monotone (M : Nat → Nat → Bool) (hW : Weak M)
    {i j : Nat} (hij : i < j) (t : Nat) :
    state M i j t = true → state M i j (t+1) = true := by
  intro ht
  obtain ⟨k, hkt, hi, hj⟩ := true_has_forward M i j t ht
  have hn := forward_no_later_backward M hW hij hkt hi hj
  unfold state
  split
  · exact ht
  · rename_i hne
    cases hbi : M i t <;> cases hbj : M j t <;> simp_all

theorem state_monotone (M : Nat → Nat → Bool) (hW : Weak M)
    {i j : Nat} (hij : i < j) {s t : Nat} (hst : s ≤ t)
    (hs : state M i j s = true) : state M i j t = true := by
  induction t with
  | zero =>
    have he : s = 0 := by omega
    simpa [he] using hs
  | succ t ih =>
    by_cases he : s = t+1
    · simpa [he] using hs
    · have hp : s ≤ t := by omega
      exact state_step_monotone M hW hij t (ih hp)

-- If the vertical difference of a later and an earlier threshold is
-- nonincreasing in the column order, the below-threshold incidence matrix
-- forbids exactly the ordered 1,0 / 0,1 pattern.
theorem monotone_difference_forbids (F : Nat → Nat → Int) (Y : Nat → Int)
    (hm : ∀ i j k l, i < j → k < l → F j l - F i l ≤ F j k - F i k)
    {i j k l : Nat} (hij : i < j) (hkl : k < l)
    (hik : Y k ≤ F i k) (hjl : Y l ≤ F j l) :
    Y l ≤ F i l ∨ Y k ≤ F j k := by
  by_cases hil : Y l ≤ F i l
  · exact Or.inl hil
  · right
    have h := hm i j k l hij hkl
    omega

-- Halfplane order example, with row slopes nonincreasing and x increasing.
-- The use of multiplication only enters via the separately supplied difference
-- inequality, so this is a universal order certificate rather than a finite check.
theorem threshold_matrix_weak (F : Nat → Nat → Int) (Y : Nat → Int)
    (hm : ∀ i j k l, i < j → k < l → F j l - F i l ≤ F j k - F i k) :
    Weak (fun i k => decide (Y k ≤ F i k)) := by
  intro i j k l hij hkl hik hjl
  simp only [decide_eq_true_eq] at hik hjl ⊢
  exact monotone_difference_forbids F Y hm hij hkl hik hjl

#print axioms true_has_forward
#print axioms forward_no_later_backward
#print axioms state_step_monotone
#print axioms state_monotone
#print axioms monotone_difference_forbids
#print axioms threshold_matrix_weak
end WeakCappedAgent57
