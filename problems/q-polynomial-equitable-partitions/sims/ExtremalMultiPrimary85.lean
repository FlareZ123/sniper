import Std.Tactic

set_option warningAsError true

namespace ExtremalMultiPrimary85

/-- Equality of unordered two-element multisets, with multiplicity. -/
def PairEq {α : Type} (a b c d : α) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def GradePairEq {α : Type} (f : Nat → α) (i j : Nat) : Prop :=
  PairEq (f i) (f (i+1)) (f j) (f (j+1))

theorem pair_refl {α : Type} (a b : α) : PairEq a b a b := Or.inl ⟨rfl,rfl⟩

theorem pair_symm {α : Type} {a b c d : α} (h : PairEq a b c d) : PairEq c d a b := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩

theorem pair_trans {α : Type} {a b c d e g : α}
    (h : PairEq a b c d) (k : PairEq c d e g) : PairEq a b e g := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> rcases k with ⟨k1,k2⟩ | ⟨k1,k2⟩
  · exact Or.inl ⟨h1.trans k1,h2.trans k2⟩
  · exact Or.inr ⟨h1.trans k1,h2.trans k2⟩
  · exact Or.inr ⟨h1.trans k2,h2.trans k1⟩
  · exact Or.inl ⟨h1.trans k2,h2.trans k1⟩

theorem adjacent_cancel {α : Type} {a b c : α} (h : PairEq a b b c) : a = c := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,_⟩
  · exact h1.trans h2
  · exact h1

/-- Step-two transports join all pairs of the same index parity. -/
theorem step_two_classes {α : Type} (f : Nat → α) (n : Nat)
    (step : ∀ t, 1 ≤ t → t+2 ≤ n → GradePairEq f t (t+2)) :
    ∀ t, 1 ≤ t → t ≤ n → GradePairEq f (if t % 2 = 1 then 1 else 2) t := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro ht hn
    by_cases h1 : t = 1
    · subst t
      exact pair_refl _ _
    by_cases h2 : t = 2
    · subst t
      exact pair_refl _ _
    have hp : t - 2 < t := by omega
    have hp1 : 1 ≤ t - 2 := by omega
    have hpn : t - 2 ≤ n := by omega
    have prior := ih (t-2) hp hp1 hpn
    have hstep := step (t-2) hp1 (by omega)
    have heq : t - 2 + 2 = t := by omega
    rw [heq] at hstep
    have hm : (t-2) % 2 = t % 2 := by omega
    rw [hm] at prior
    exact pair_trans prior hstep

/-- One adjacent transport connects the two parity classes. -/
theorem pair_chain {α : Type} (f : Nat → α) (n : Nat)
    (step : ∀ t, 1 ≤ t → t+2 ≤ n → GradePairEq f t (t+2))
    (seed : ∃ s, 1 ≤ s ∧ s+1 ≤ n ∧ GradePairEq f s (s+1)) :
    ∀ t, 1 ≤ t → t ≤ n → GradePairEq f 1 t := by
  obtain ⟨s,hs,hsn,he⟩ := seed
  have p := step_two_classes f n step s hs (by omega)
  have q := step_two_classes f n step (s+1) (by omega) hsn
  have h12 : GradePairEq f 1 2 := by
    by_cases hodd : s % 2 = 1
    · have hnot : ¬ (s+1) % 2 = 1 := by omega
      simp only [ite_eq_left hodd] at p
      simp only [ite_eq_right hnot] at q
      exact pair_trans (pair_trans p he) (pair_symm q)
    · have hyes : (s+1) % 2 = 1 := by omega
      simp only [ite_eq_right hodd] at p
      simp only [ite_eq_left hyes] at q
      exact pair_symm (pair_trans (pair_trans p he) (pair_symm q))
  intro t ht hn
  have h := step_two_classes f n step t ht hn
  by_cases hodd : t % 2 = 1
  · simpa only [ite_eq_left hodd] using h
  · simp only [ite_eq_right hodd] at h
    exact pair_trans h12 h

/-- The extra endpoint comparison in the all-repeated case. -/
theorem append_endpoint {α : Type} (f : Nat → α) (D : Nat) (hD : 2 ≤ D)
    (h : ∀ t, 1 ≤ t → t ≤ D-1 → GradePairEq f 1 t)
    (last : GradePairEq f (D-1) D) :
    ∀ t, 1 ≤ t → t ≤ D → GradePairEq f 1 t := by
  intro t ht htd
  by_cases he : t = D
  · subst t
    exact pair_trans (h (D-1) (by omega) (by omega)) last
  · exact h t ht (by omega)

/-- A constant unordered consecutive pair means parity residues (possibly equal). -/
theorem alternating {α : Type} (f : Nat → α) (D : Nat)
    (h : ∀ t, 1 ≤ t → t ≤ D → GradePairEq f 1 t) :
    ∀ t, 1 ≤ t → t ≤ D+1 → f t = f (if t % 2 = 1 then 1 else 2) := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro ht htd
    by_cases h1 : t = 1
    · subst t
      rfl
    by_cases h2 : t = 2
    · subst t
      rfl
    have hp : 1 ≤ t-2 := by omega
    have hlow := h (t-2) hp (by omega)
    have hhigh := h (t-1) (by omega) (by omega)
    have hpq := pair_trans (pair_symm hlow) hhigh
    have heq : t-2+1=t-1 := by omega
    have heq' : t-1+1=t := by omega
    unfold GradePairEq at *
    rw [heq,heq'] at hpq
    have hf : f (t-2) = f t := adjacent_cancel hpq
    have hrec := ih (t-2) (by omega) hp (by omega)
    have hm : (t-2)%2=t%2 := by omega
    rw [hm] at hrec
    exact hf.symm.trans hrec

/-- Distinct adjacent integer-eigenvalue traces. -/
theorem adjacent_trace_ne (f : Nat → Int) (t : Nat)
    (different : f t ≠ f (t+2)) : f t + f (t+1) ≠ f (t+1) + f (t+2) := by
  intro h
  apply different
  omega

/-- With one high coordinate per factor, double demand in k coordinates costs 2k. -/
theorem double_demand (k letters incidences : Nat)
    (cover : 2*k ≤ incidences) (single : incidences ≤ letters) : 2*k ≤ letters := by omega

/-- A missing pair or one singleton replacement beats the extremal purity budget. -/
theorem shorter_budget (m r : Nat) (hm : 1 ≤ m) :
    2*(m-1)+r+2 ≤ 2*m+r ∧ 2*(m-1)+1+r+1 ≤ 2*m+r := by omega

#print axioms pair_trans
#print axioms adjacent_cancel
#print axioms step_two_classes
#print axioms pair_chain
#print axioms append_endpoint
#print axioms alternating
#print axioms adjacent_trace_ne
#print axioms double_demand
#print axioms shorter_budget

end ExtremalMultiPrimary85
