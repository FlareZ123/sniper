import Std

namespace GenusCancellation142

-- The arithmetic residue of a genus rank. The rank formula for class
-- groups and the identification with Deuring's formula are proved in prose.
theorem pow_two_parity (r : Nat) : 2 ^ r % 2 = if r = 0 then 1 else 0 := by
  cases r with
  | zero => decide
  | succ r => simp [Nat.pow_succ]

theorem rank_one_quotient (r delta : Nat) (hr : 0 < r) (hd : delta <= 1) :
    2 ^ (r - delta) % 2 = if r = 1 ∧ delta = 1 then 1 else 0 := by
  rw [pow_two_parity]
  have he : r - delta = 0 ↔ r = 1 ∧ delta = 1 := by omega
  simp only [he]

theorem rank_one_genus (r : Nat) (hr : 0 < r) :
    2 ^ (r - 1) % 2 = if r = 1 then 1 else 0 := by
  rw [pow_two_parity]
  have he : r - 1 = 0 ↔ r = 1 := by omega
  simp only [he]

-- A nonzero least signed term cannot be cancelled by terms with larger exponents.
theorem signed_tail_valuation (a : Nat) (b : Int) (s : Int) (hs : s = 1 ∨ s = -1) :
    s * (2 : Int) ^ a + (2 : Int) ^ (a+1) * b = (2 : Int) ^ a * (s + 2*b) ∧
    (s+2*b) % 2 = 1 := by
  constructor
  · rw [Int.pow_succ]
    grind
  · rcases hs with hs | hs <;> omega

-- Exact parity criterion for the minimal squarefree-divisor exponent.
theorem pure_valuation_bound (s q : Nat) (hs : 1 <= s) (hq : 1 <= q) :
    2 ^ (s-1) * q = s ↔ (s = 1 ∨ s = 2) ∧ q = 1 := by
  have exp_gt (j : Nat) : 2 ^ (j+2) > j+3 := by
    induction j with
    | zero => decide
    | succ j ih => rw [show j+1+2=j+2+1 by omega, Nat.pow_succ]; omega
  constructor
  · intro h
    by_cases h3 : 3 <= s
    · have hp := exp_gt (s-3)
      have he : s-3+2 = s-1 := by omega
      rw [he] at hp
      have hm := Nat.mul_le_mul_left (2 ^ (s-1)) hq
      simp at hm
      omega
    · have hsmall : s = 1 ∨ s = 2 := by omega
      rcases hsmall with he | he <;> subst s <;> simp at h ⊢ <;> omega
  · rintro ⟨h, rfl⟩
    rcases h with rfl | rfl <;> decide

-- If the remainder of an exact class number quotient has prescribed parity,
-- summing over finite orders gives the parity of the corresponding counts.
theorem sum_parity {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x % 2 = g x % 2) :
    (l.map f).sum % 2 = (l.map g).sum % 2 := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    rw [Nat.add_mod (f x), Nat.add_mod (g x), hx, ht]

#print axioms pow_two_parity
#print axioms rank_one_quotient
#print axioms rank_one_genus
#print axioms signed_tail_valuation
#print axioms pure_valuation_bound
#print axioms sum_parity

end GenusCancellation142
