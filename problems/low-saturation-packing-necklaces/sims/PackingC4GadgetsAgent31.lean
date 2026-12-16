import Std

/-! Independent finite kernel checks of the local completion lemmas for
El Zein--Mortada Conjecture 4. Positive colors are 0..3, the protected
palette R is 0..2, and 4 means 'no excluded color'. The global star
normal form, Hall argument and dependency decomposition are mathematical
arguments, not asserted to be formalized here. -/

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option synthInstance.maxSize 100000
set_option synthInstance.maxHeartbeats 0

local instance finiteForall (n : Nat) (p : Fin n → Prop)
    [dp : ∀ i, Decidable (p i)] : Decidable (∀ i, p i) := by
  induction n with
  | zero => exact isTrue (fun i => Fin.elim0 i)
  | succ n ih =>
    letI : Decidable (∀ i : Fin n, p i.succ) := ih (fun i => p i.succ)
    exact decidable_of_iff (p 0 ∧ ∀ i : Fin n, p i.succ) Fin.forall_fin_succ.symm

local instance finiteExists (n : Nat) (p : Fin n → Prop)
    [dp : ∀ i, Decidable (p i)] : Decidable (∃ i, p i) := by
  induction n with
  | zero => exact isFalse (fun ⟨i, _⟩ => Fin.elim0 i)
  | succ n ih =>
    letI : Decidable (∃ i : Fin n, p i.succ) := ih (fun i => p i.succ)
    exact decidable_of_iff (p 0 ∨ ∃ i : Fin n, p i.succ) Fin.exists_fin_succ.symm

abbrev PairOK (b a₁ a₂ : Fin 3) (t d : Fin 5) : Prop :=
  a₁ ≠ a₂ → (t.val = 4 ∨ d.val ≠ t.val) →
  ∃ x : Fin 3, ∃ h : Fin 4,
    x ≠ b ∧ h.val ≠ b.val ∧ h.val ≠ x.val ∧
    h.val ≠ t.val ∧ x.val ≠ d.val ∧
    (x = a₁ ∨ x = a₂ ∨ h.val = a₁.val ∨ h.val = a₂.val)

abbrev TripleOK (a₁ a₂ b₁ b₂ : Fin 3) (t u d : Fin 5) : Prop :=
  a₁ ≠ a₂ → b₁ ≠ b₂ →
  ∃ x : Fin 3, ∃ h j : Fin 4,
    x.val ≠ d.val ∧ h.val ≠ x.val ∧ j.val ≠ x.val ∧ h ≠ j ∧
    h.val ≠ t.val ∧ j.val ≠ u.val ∧
    (x = a₁ ∨ x = a₂ ∨ h.val = a₁.val ∨ h.val = a₂.val) ∧
    (x = b₁ ∨ x = b₂ ∨ j.val = b₁.val ∨ j.val = b₂.val)

/-- The conservative pair message works for every palette. -/
theorem pair_message : ∀ b a₁ a₂ : Fin 3, ∀ t d : Fin 5,
    PairOK b a₁ a₂ t d := by decide

/-- The triple message needs no restriction on the incoming color. -/
theorem triple_message : ∀ a₁ a₂ b₁ b₂ : Fin 3, ∀ t u d : Fin 5,
    TripleOK a₁ a₂ b₁ b₂ t u d := by decide

#print axioms pair_message
#print axioms triple_message
