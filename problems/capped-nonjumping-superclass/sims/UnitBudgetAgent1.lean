import Std

namespace UnitBudgetAgent1

/-- Strong separation without imposing the order of the two sets. -/
def Sep (A B : Nat → Prop) : Prop :=
  (∀ a b, A a → ¬ B a → B b → ¬ A b → a < b) ∨
  (∀ a b, A a → ¬ B a → B b → ¬ A b → b < a)

def addZero (A : Nat → Prop) : Nat → Prop := fun x => x = 0 ∨ A x

def Subset (A B : Nat → Prop) : Prop := ∀ x, A x → B x

/-- Deletion fibers containing two sets have comparable projections. -/
theorem doubledFiberChain (A B : Nat → Prop) (ha : ¬ A 0) (hb : ¬ B 0)
    (h₁ : Sep (addZero A) B) (h₂ : Sep A (addZero B)) :
    Subset A B ∨ Subset B A := by
  classical
  apply Classical.byContradiction
  intro hn
  have hab : ¬ Subset A B := fun h => hn (Or.inl h)
  have hba : ¬ Subset B A := fun h => hn (Or.inr h)
  simp only [Subset, Classical.not_forall, Classical.not_imp] at hab hba
  obtain ⟨a, aA, aB⟩ := hab
  obtain ⟨b, bB, bA⟩ := hba
  have ap : a ≠ 0 := by intro e; subst a; exact ha aA
  have bp : b ≠ 0 := by intro e; subst b; exact hb bB
  have ha0 : addZero A a := Or.inr aA
  have hb0 : addZero B b := Or.inr bB
  have hna : ¬ addZero B a := by
    intro h; exact h.elim ap aB
  have hnb : ¬ addZero A b := by
    intro h; exact h.elim bp bA
  rcases h₁ with h₁ | h₁
  · have hab' := h₁ a b ha0 aB bB hnb
    rcases h₂ with h₂ | h₂
    · have h := h₂ a 0 aA hna (Or.inl rfl) ha
      omega
    · have h := h₂ a b aA hna hb0 bA
      omega
  · have h := h₁ 0 b (Or.inl rfl) hb bB hnb
    omega

/-- Removing zero preserves strong separation on the remaining labels. -/
theorem sepDelete (A B : Nat → Prop) (h : Sep A B) :
    Sep (fun x => A x ∧ x ≠ 0) (fun x => B x ∧ x ≠ 0) := by
  rcases h with h | h
  · left
    intro a b ha hb hc hd
    exact h a b ha.1 (fun t => hb ⟨t, ha.2⟩) hc.1 (fun t => hd ⟨t, hc.2⟩)
  · right
    intro a b ha hb hc hd
    exact h a b ha.1 (fun t => hb ⟨t, ha.2⟩) hc.1 (fun t => hd ⟨t, hc.2⟩)

/-- The complements of integer intervals ordered by their left endpoints
    have no forbidden ordered diagonal. -/
theorem intervalComplements (l r l' r' a b : Nat)
    (hl : l ≤ l') (ha : ¬ (l ≤ a ∧ a ≤ r)) (hb : l ≤ b ∧ b ≤ r)
    (ha' : l' ≤ a ∧ a ≤ r') (hb' : ¬ (l' ≤ b ∧ b ≤ r')) :
    b < a := by omega

/-- Twice the tail bound at h is 2+q(q+1)-h(h+1).
    This exact recurrence is the induction's cardinality arithmetic. -/
theorem tailRecurrence (q h : Nat) (hq : 0 < q) (hh : 0 < h) (hle : h ≤ q) :
    q*(q+1) + (h-1)*h = (q-1)*q + h*(h+1) + 2*(q-h) := by
  have eq : q - 1 + 1 = q := by omega
  have eh : h - 1 + 1 = h := by omega
  have qprod : (q-1)*q + q = q*q := by
    calc
      (q-1)*q + q = ((q-1)+1)*q := (Nat.succ_mul (q-1) q).symm
      _ = q*q := by rw [eq]
  have hprod : (h-1)*h + h = h*h := by
    calc
      (h-1)*h + h = ((h-1)+1)*h := (Nat.succ_mul (h-1) h).symm
      _ = h*h := by rw [eh]
  simp only [Nat.mul_add, Nat.mul_one]
  omega

#print axioms doubledFiberChain
#print axioms sepDelete
#print axioms intervalComplements
#print axioms tailRecurrence

end UnitBudgetAgent1
