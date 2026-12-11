import Std

namespace Sniper.Agent78

/-- The literal membership pattern from Chhabra--Garcia III, Problem 8.3. -/
def Avoid (S : Nat → Prop) : Prop :=
  ∀ n, S n → S (n+1) → S (n+2)

def FrobeniusAt (S : Nat → Prop) (F : Nat) : Prop :=
  ¬ S F ∧ ∀ n, F < n → S n

def StepClosed (S : Nat → Prop) (m : Nat) : Prop :=
  ∀ n, S n → S (n+m)

def Active (S : Nat → Prop) (m F r : Nat) : Prop :=
  ∃ n, n < F ∧ S n ∧ n % m = r

theorem pair_forces_tail {S : Nat → Prop} (h : Avoid S) {n : Nat}
    (h0 : S n) (h1 : S (n+1)) : ∀ k, S (n+k) := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h2 : k < 2
    · have hk : k = 0 ∨ k = 1 := by omega
      rcases hk with rfl | rfl
      · simpa using h0
      · exact h1
    · have e : n+k = (n+(k-2))+2 := by omega
      rw [e]
      apply h
      · exact ih (k-2) (by omega)
      · rw [show n+(k-2)+1 = n+(k-1) by omega]
        exact ih (k-1) (by omega)

theorem avoidance_iff_no_small_pair {S : Nat → Prop} {F : Nat}
    (hf : FrobeniusAt S F) : Avoid S ↔ ∀ n, n+1 < F → ¬ (S n ∧ S (n+1)) := by
  constructor
  · intro h n hn hp
    apply hf.1
    have ht := pair_forces_tail h hp.1 hp.2 (F-n)
    rwa [show n+(F-n)=F by omega] at ht
  · intro h n h0 h1
    by_cases hn : n+1 < F
    · exact False.elim (h n hn ⟨h0,h1⟩)
    · have hne : n+1 ≠ F := fun e => hf.1 (e ▸ h1)
      exact hf.2 _ (by omega)

theorem step_iter {S : Nat → Prop} {m n : Nat} (h : StepClosed S m)
    (hn : S n) (k : Nat) : S (n + m*k) := by
  induction k with
  | zero => simpa using hn
  | succ k ih => simpa [Nat.mul_succ, Nat.add_assoc] using h _ ih

theorem same_residue_up {S : Nat → Prop} {m a b : Nat} (h : StepClosed S m)
    (ha : S a) (hab : a ≤ b) (hr : a % m = b % m) : S b := by
  have hqa := Nat.div_le_div_right (c := m) hab
  have h1 := Nat.mod_add_div a m
  have h2 := Nat.mod_add_div b m
  have he : a + m*(b/m-a/m) = b := by
    rw [Nat.mul_sub_left_distrib]
    omega
  rw [← he]
  exact step_iter h ha _

theorem active_has_top {S : Nat → Prop} {m F r : Nat} (hm : 0 < m)
    (h : StepClosed S m) (hr : Active S m F r) :
    ∃ n, n < F ∧ F ≤ n+m ∧ S n ∧ n % m = r := by
  obtain ⟨a, ha, hs, hres⟩ := hr
  let n := a + m*((F-1-a)/m)
  have he := Nat.mod_add_div (F-1-a) m
  have hl := Nat.mod_lt (F-1-a) hm
  refine ⟨n, ?_, ?_, step_iter h hs _, ?_⟩
  · dsimp [n]; omega
  · dsimp [n]; omega
  · dsimp [n]; rwa [Nat.add_mul_mod_self_left]

theorem active_not_frobenius_residue {S : Nat → Prop} {m F : Nat}
    (h : StepClosed S m) (hF : ¬ S F) : ¬ Active S m F (F % m) := by
  intro ⟨a, ha, hs, hr⟩
  exact hF (same_residue_up h hs (by omega) hr)

/-- Two top representatives of consecutive residues below a missing F are
    consecutive integers. The wraparound at F's residue cannot occur. -/
theorem adjacent_active_iff_small_pair {S : Nat → Prop} {m F : Nat}
    (hm : 1 < m) (h : StepClosed S m) (hF : ¬ S F) :
    (∃ r, Active S m F r ∧ Active S m F ((r+1)%m)) ↔
    ∃ n, n+1 < F ∧ S n ∧ S (n+1) := by
  constructor
  · intro ⟨r, hr, hr'⟩
    obtain ⟨a, ha, hatop, hsa, har⟩ := active_has_top (by omega) h hr
    obtain ⟨b, hb, hbtop, hsb, hbr⟩ := active_has_top (by omega) h hr'
    have he : (a+1)%m = b%m := by
      rw [Nat.add_mod, har, Nat.mod_eq_of_lt hm, hbr]
    have hanF : a+1 ≠ F := by
      intro eq
      have e : b % m = F % m := by rw [←eq]; exact he.symm
      exact hF (same_residue_up h hsb (by omega) e)
    have heq : a+1 = b := by
      have h1 := Nat.mod_add_div (a+1) m
      have h2 := Nat.mod_add_div b m
      by_cases hl : (a+1)/m ≤ b/m
      · have hk := Nat.mul_le_mul_left m hl
        have hab : a+1 ≤ b := by omega
        by_cases e : (a+1)/m = b/m
        · rw [e] at h1; omega
        · have hh : (a+1)/m+1 ≤ b/m := by omega
          have hk' := Nat.mul_le_mul_left m hh
          rw [Nat.mul_add, Nat.mul_one] at hk'
          omega
      · have hh : b/m+1 ≤ (a+1)/m := by omega
        have hk' := Nat.mul_le_mul_left m hh
        rw [Nat.mul_add, Nat.mul_one] at hk'
        omega
    exact ⟨a, by omega, hsa, heq ▸ hsb⟩
  · intro ⟨a, ha, h0, h1⟩
    refine ⟨a%m, ⟨a, by omega, h0, rfl⟩, ⟨a+1, ha, h1, ?_⟩⟩
    rw [Nat.add_mod, Nat.mod_eq_of_lt hm]

theorem avoidance_iff_cycle_independent {S : Nat → Prop} {m F : Nat}
    (hm : 1 < m) (h : StepClosed S m) (hf : FrobeniusAt S F) :
    Avoid S ↔ ¬ ∃ r, Active S m F r ∧ Active S m F ((r+1)%m) := by
  rw [adjacent_active_iff_small_pair hm h hf.1, avoidance_iff_no_small_pair hf]
  constructor
  · intro h' ⟨n, hn, h0, h1⟩
    exact h' n hn ⟨h0,h1⟩
  · intro h' n hn ⟨h0,h1⟩
    exact h' ⟨n,hn,h0,h1⟩

#print axioms avoidance_iff_cycle_independent
#print axioms active_not_frobenius_residue
end Sniper.Agent78
