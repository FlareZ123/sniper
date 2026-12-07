import Std

namespace DenseFiber17

-- Carry after scanning a prefix of preferences. All arithmetic is on Nat.
def carry : Nat → List Nat → Nat
  | q, [] => q
  | q, c :: cs => carry (q + c - 1) cs

def qAt (c : List Nat) (i : Nat) : Nat := carry 0 (c.take i)

def decAt (c : List Nat) (j : Nat) : List Nat :=
  c.set j (c[j]?.getD 0 - 1)

theorem carry_append (q : Nat) (a b : List Nat) :
    carry q (a ++ b) = carry (carry q a) b := by
  induction a generalizing q with
  | nil => rfl
  | cons x xs ih => simp [carry, ih]

theorem carry_mono (a b : Nat) (h : a ≤ b) (c : List Nat) :
    carry a c ≤ carry b c := by
  induction c generalizing a b with
  | nil => exact h
  | cons x xs ih => exact ih _ _ (by omega)

theorem carry_set_decrease (c : List Nat) (j q : Nat) :
    carry q (decAt c j) ≤ carry q c := by
  induction c generalizing j q with
  | nil => simp [decAt]
  | cons x xs ih =>
    cases j with
    | zero =>
      simp only [decAt, List.getElem?_cons_zero, Option.getD_some,
        List.set_cons_zero, carry]
      apply carry_mono
      omega
    | succ j =>
      simp only [decAt, List.getElem?_cons_succ, List.set_cons_succ, carry]
      exact ih j (q + x - 1)

theorem carry_zero_stays_zero (c : List Nat) (j q : Nat)
    (h : carry q c = 0) : carry q (decAt c j) = 0 := by
  have := carry_set_decrease c j q
  omega

-- No step at a higher label can change the carry at an earlier label.
theorem carry_higher_delete (c : List Nat) (i j q : Nat) (h : i ≤ j) :
    carry q ((decAt c j).take i) = carry q (c.take i) := by
  induction c generalizing i j q with
  | nil => simp [decAt]
  | cons x xs ih =>
    cases i with
    | zero => simp [carry]
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        simp only [decAt, List.getElem?_cons_succ, List.set_cons_succ,
          List.take_succ_cons, carry]
        exact ih i j (q + x - 1) (by omega)

def cnt (c : List Nat) (j : Nat) : Nat := c[j]?.getD 0

theorem decAt_length (c : List Nat) (j : Nat) :
    (decAt c j).length = c.length := by simp [decAt]

theorem cnt_dec_other (c : List Nat) (i j : Nat) (h : i ≠ j) :
    cnt (decAt c j) i = cnt c i := by
  simp [cnt, decAt, List.getElem?_set_ne (Ne.symm h)]

theorem cnt_dec_self (c : List Nat) (j : Nat) (h : j < c.length) :
    cnt (decAt c j) j = cnt c j - 1 := by
  simp [cnt, decAt, List.getElem?_set_self h]

theorem qAt_mono_delete (c : List Nat) (i j : Nat) :
    qAt (decAt c j) i ≤ qAt c i := by
  by_cases h : i ≤ j
  · exact Nat.le_of_eq (carry_higher_delete c i j 0 h)
  · have hi : j < i := by omega
    unfold qAt decAt
    rw [List.take_set]
    have he : (c.take i)[j]? = c[j]? := by simp [hi]
    rw [← he]
    exact carry_set_decrease (c.take i) j 0

theorem qAt_succ (c : List Nat) (j : Nat) (h : j < c.length) :
    qAt c (j+1) = qAt c j + cnt c j - 1 := by
  unfold qAt cnt
  rw [List.take_add_one, carry_append, List.getElem?_eq_getElem h]
  simp [carry]

-- A credit is either the root of a live excursion or an already lucky
-- singleton. Every credit survives until it is consumed by a zero event.
def Credit (c : List Nat) (j : Nat) : Prop :=
    (cnt c j = 2 ∧ qAt c j = 0) ∨
    (cnt c j = 1 ∧ qAt c (j+1) = 0)

instance (c : List Nat) (j : Nat) : Decidable (Credit c j) := by
  unfold Credit
  infer_instance

theorem credit_other (c : List Nat) (i j : Nat) (h : i ≠ j)
    (hc : Credit c i) : Credit (decAt c j) i := by
  unfold Credit at *
  rw [cnt_dec_other c i j h]
  rcases hc with ⟨hcnt, hq⟩ | ⟨hcnt, hq⟩
  · left
    exact ⟨hcnt, by have := qAt_mono_delete c i j; omega⟩
  · right
    exact ⟨hcnt, by have := qAt_mono_delete c (i+1) j; omega⟩

theorem root_open_credit (c : List Nat) (j : Nat) (hj : j < c.length)
    (hcnt : cnt c j = 2) (hq : qAt c j = 0) :
    qAt c (j+1) = 1 ∧ Credit (decAt c j) j := by
  constructor
  · rw [qAt_succ c j hj, hcnt, hq]
  · right
    have hl : j < (decAt c j).length := by simpa [decAt_length] using hj
    have he : cnt (decAt c j) j = 1 := by rw [cnt_dec_self c j hj, hcnt]
    refine ⟨he, ?_⟩
    rw [qAt_succ _ _ hl, he]
    have hm := qAt_mono_delete c j j
    omega

theorem credit_lost_only_zero (c : List Nat) (i j : Nat)
    (hj : j < c.length) (hc : Credit c i) :
    Credit (decAt c j) i ∨ (i = j ∧ qAt c (j+1) = 0) := by
  by_cases h : i = j
  · subst i
    rcases hc with ⟨hcnt, hq⟩ | ⟨hcnt, hq⟩
    · exact Or.inl (root_open_credit c j hj hcnt hq).2
    · exact Or.inr ⟨rfl, hq⟩
  · exact Or.inl (credit_other c i j h hc)

def credits (c : List Nat) : List Nat :=
    (List.range c.length).filter (fun j => decide (Credit c j))

theorem mem_credits (c : List Nat) (i : Nat) :
    i ∈ credits c ↔ i < c.length ∧ Credit c i := by
  simp [credits]

theorem credits_nodup (c : List Nat) : (credits c).Nodup := by
  exact List.filter_sublist.nodup List.nodup_range

theorem credits_decrease_bound (c : List Nat) (j : Nat) (hj : j < c.length) :
    (credits c).length ≤ (credits (decAt c j)).length +
      (if qAt c (j+1) = 0 then 1 else 0) := by
  by_cases hz : qAt c (j+1) = 0
  · simp only [hz, ite_true]
    have hsub : credits c ⊆ j :: credits (decAt c j) := by
      intro i hi
      have ⟨hil, hic⟩ := (mem_credits c i).mp hi
      rcases credit_lost_only_zero c i j hj hic with hkeep | hlost
      · exact List.mem_cons.mpr (Or.inr ((mem_credits _ _).mpr ⟨by simpa [decAt_length] using hil, hkeep⟩))
      · exact List.mem_cons.mpr (Or.inl hlost.1)
    have h := (credits_nodup c).length_le_of_subset hsub
    simpa [Nat.add_comm] using h
  · simp only [hz, ite_false, Nat.add_zero]
    apply (credits_nodup c).length_le_of_subset
    intro i hi
    have ⟨hil, hic⟩ := (mem_credits c i).mp hi
    rcases credit_lost_only_zero c i j hj hic with hkeep | hlost
    · exact (mem_credits _ _).mpr ⟨by simpa [decAt_length] using hil, hkeep⟩
    · exact False.elim (hz hlost.2)

-- A completion is a sequence of positive-count decrements ending empty.
-- We permit more sequences than the Stirling stack rule: the credit bound
-- therefore applies, a fortiori, to actual legal reverse parking paths.
inductive Completes : List Nat → List Nat → Prop
  | done (c : List Nat) (h : ∀ i, cnt c i = 0) : Completes c []
  | step (c : List Nat) (j : Nat) (js : List Nat)
      (h : j < c.length) (hc : cnt c j > 0)
      (rest : Completes (decAt c j) js) : Completes c (j::js)

def zeroEvents : List Nat → List Nat → Nat
  | _, [] => 0
  | c, j::js => (if qAt c (j+1) = 0 then 1 else 0) + zeroEvents (decAt c j) js

theorem zero_credit_budget (c js : List Nat) (h : Completes c js) :
    (credits c).length ≤ zeroEvents c js := by
  induction h with
  | done c h =>
    have he : credits c = [] := by
      apply List.eq_nil_iff_forall_not_mem.mpr
      intro i hi
      have hc := ((mem_credits c i).mp hi).2
      unfold Credit at hc
      rw [h i] at hc
      omega
    simp [he, zeroEvents]
  | step c j js hj hc rest ih =>
    have hb := credits_decrease_bound c j hj
    simp only [zeroEvents]
    omega

-- The arithmetic kernel of the component-shuffle count: all ambiguous
-- lower choices use positive events of a closed block, and all ambiguous
-- upper choices open different twos of the other block.
theorem two_component_budget (n l r s a b : Nat)
    (hl : 1 ≤ l) (hdisj : l + r ≤ n) (hs : s ≤ r)
    (ha : a ≤ l-1) (hb : b ≤ s) : a+b ≤ n-1 := by omega

-- Coarse dense bound: 8^n * L^(floor(n/2)) ≤ (64L)^ceil(n/2).
-- Combined with the elementary factorial lower bound in the manuscript.
theorem dense_exponent_budget (n L m : Nat) (hm : m = (n+1)/2)
    (hL : 1 ≤ L) : 8^n * L^(n/2) ≤ (64*L)^m := by
  have hn : n ≤ 2*m := by omega
  have hd : n/2 ≤ m := by omega
  have h8 : 8^n ≤ 8^(2*m) := Nat.pow_le_pow_right (by decide) hn
  have hLp : L^(n/2) ≤ L^m := Nat.pow_le_pow_right hL hd
  calc
    8^n * L^(n/2) ≤ 8^(2*m) * L^m := Nat.mul_le_mul h8 hLp
    _ = (64*L)^m := by rw [Nat.pow_mul, Nat.mul_pow]

#print axioms zero_credit_budget
#print axioms root_open_credit
#print axioms two_component_budget
#print axioms dense_exponent_budget
end DenseFiber17
