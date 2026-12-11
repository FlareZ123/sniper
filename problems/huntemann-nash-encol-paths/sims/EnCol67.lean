import Std

namespace EnCol67

/-- The occupied sites are indexed in increasing order; colors are Boolean. -/
def Increasing (p : Nat → Nat) (n : Nat) : Prop :=
  ∀ i j, i < j → j < n → p i < p j

def Legal (p : Nat → Nat) (c : Nat → Bool) (n k : Nat) : Prop :=
  ∀ i j, i < j → j < n → c i = c j → k < p j - p i

def Local (p : Nat → Nat) (c : Nat → Bool) (n k : Nat) : Prop :=
  (∀ i, i + 1 < n → p (i + 1) - p i ≤ k → c i ≠ c (i + 1)) ∧
  (∀ i, i + 2 < n → k < p (i + 2) - p i)

theorem bool_two_flips (a b c : Bool) (hab : a ≠ b) (hbc : b ≠ c) : a = c := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem legal_iff_local (p : Nat → Nat) (c : Nat → Bool) (n k : Nat)
    (hp : Increasing p n) : Legal p c n k ↔ Local p c n k := by
  constructor
  · intro h
    constructor
    · intro i hi hg he
      have hl := h i (i+1) (by omega) hi he
      omega
    · intro i hi
      have h1 := hp i (i+1) (by omega) (by omega)
      have h2 := hp (i+1) (i+2) (by omega) hi
      by_cases h01 : c i = c (i+1)
      · have hl := h i (i+1) (by omega) (by omega) h01
        omega
      · by_cases h12 : c (i+1) = c (i+2)
        · have hl := h (i+1) (i+2) (by omega) hi h12
          omega
        · exact h i (i+2) (by omega) hi (bool_two_flips _ _ _ h01 h12)
  · intro h i j hij hj hc
    by_cases hstep : j = i+1
    · subst j
      by_cases hh : k < p (i+1) - p i
      · exact hh
      · have hg : p (i+1) - p i ≤ k := by omega
        exact False.elim (h.1 i hj hg hc)
    · have hskip : i+2 ≤ j := by omega
      have hthird := h.2 i (by omega)
      have hle : p (i+2) ≤ p j := by
        by_cases he : i+2 = j
        · simp [he]
        · exact Nat.le_of_lt (hp (i+2) j (by omega) hj)
      omega

theorem gap_sum (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c) :
    c-a = (b-a)+(c-b) := by omega

def ClusterLocal (p : Nat → Nat) (c : Nat → Bool) (n k : Nat) : Prop :=
  (∀ i, i + 1 < n → p (i+1)-p i ≤ k → c i ≠ c (i+1)) ∧
  (∀ i, i + 2 < n → p (i+1)-p i ≤ k → p (i+2)-p (i+1) ≤ k →
    k < (p (i+1)-p i)+(p (i+2)-p (i+1)))

theorem local_iff_cluster (p : Nat → Nat) (c : Nat → Bool) (n k : Nat)
    (hp : Increasing p n) : Local p c n k ↔ ClusterLocal p c n k := by
  constructor
  · intro h
    refine ⟨h.1, ?_⟩
    intro i hi _ _
    have h1 := hp i (i+1) (by omega) (by omega)
    have h2 := hp (i+1) (i+2) (by omega) hi
    have hl := h.2 i hi
    omega
  · intro h
    refine ⟨h.1, ?_⟩
    intro i hi
    have h1 := hp i (i+1) (by omega) (by omega)
    have h2 := hp (i+1) (i+2) (by omega) hi
    by_cases ha : p (i+1)-p i ≤ k
    · by_cases hb : p (i+2)-p (i+1) ≤ k
      · have hsum := h.2 i hi ha hb
        omega
      · omega
    · omega

theorem legal_iff_cluster (p : Nat → Nat) (c : Nat → Bool) (n k : Nat)
    (hp : Increasing p n) : Legal p c n k ↔ ClusterLocal p c n k :=
  (legal_iff_local p c n k hp).trans (local_iff_cluster p c n k hp)

theorem alternating_unique (c d : Nat → Bool) (n : Nat)
    (hc : ∀ i, i+1<n → c i ≠ c (i+1))
    (hd : ∀ i, i+1<n → d i ≠ d (i+1))
    (h0 : c 0 = d 0) : ∀ i, i<n → c i = d i := by
  intro i
  induction i with
  | zero => intro _; exact h0
  | succ i ih =>
    intro hi
    have hprev := ih (by omega)
    have hci := hc i (by omega)
    have hdi := hd i (by omega)
    rw [hprev] at hci
    exact bool_two_flips _ _ _ (Ne.symm hci) hdi

#print axioms legal_iff_cluster
#print axioms alternating_unique

end EnCol67
