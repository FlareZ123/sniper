import Std

/-! Independent finite-index checks for the bidiagonal minor argument. -/

theorem bidiagonal_pairing_order (a b c d : Nat) (hab : a < b)
    (hc : a ≤ c ∧ c ≤ a+1) (hd : b ≤ d ∧ d ≤ b+1)
    (hne : c ≠ d) : c < d := by omega

theorem increasing_gap (f : Nat → Nat) (n i k : Nat)
    (h : ∀ j, j+1 < n → f j < f (j+1)) (hik : i+k < n) :
    f i + k ≤ f (i+k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h₁ := ih (by omega)
    have h₂ := h (i+k) (by omega)
    have heq : i+(k+1) = i+k+1 := by omega
    rw [heq]
    omega

theorem increasing_selfmap_identity (f : Nat → Nat) (n i : Nat)
    (hrange : ∀ j, j < n → f j < n)
    (h : ∀ j, j+1 < n → f j < f (j+1)) (hi : i < n) : f i = i := by
  have hlo := increasing_gap f n 0 i h (by omega)
  have hhi := increasing_gap f n i (n-1-i) h (by omega)
  have hlast := hrange (n-1) (by omega)
  have heq : i+(n-1-i) = n-1 := by omega
  rw [heq] at hhi
  simp at hlo
  omega

theorem height_bound (n : Nat) (f : Nat → Nat) (hn : f n = 0)
    (h : ∀ i, i < n → f i ≤ f (i+1)+1) :
    ∀ i, i ≤ n → f i ≤ n-i := by
  intro i hi
  have aux : ∀ k, k ≤ n → f (n-k) ≤ k := by
    intro k hk
    induction k with
    | zero => simpa using hn
    | succ k ih =>
      have h₁ := ih (by omega)
      have h₂ := h (n-(k+1)) (by omega)
      have heq : n-(k+1)+1 = n-k := by omega
      rw [heq] at h₂
      omega
  have h₁ := aux (n-i) (by omega)
  have heq : n-(n-i) = i := by omega
  rwa [heq] at h₁

#print axioms bidiagonal_pairing_order
#print axioms increasing_gap
#print axioms increasing_selfmap_identity
#print axioms height_bound
