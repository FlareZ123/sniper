import Std

namespace PosetCompletion7

variable {V : Type} (R : V → V → Prop)

def feasible (p : V → Option Bool) : Prop :=
  ∀ u v, p u = some true → p v = some false → ¬ R u v

def completion (p : V → Option Bool) (v : V) : Prop :=
  ∃ u, p u = some true ∧ R u v

theorem completion_upset (p : V → Option Bool)
    (trans : ∀ a b c, R a b → R b c → R a c) :
    ∀ a b, completion R p a → R a b → completion R p b := by
  intro a b ⟨u, hu, hua⟩ hab
  exact ⟨u, hu, trans u a b hua hab⟩

theorem completion_true (p : V → Option Bool) (refl : ∀ a, R a a)
    (a : V) (ha : p a = some true) : completion R p a :=
  ⟨a, ha, refl a⟩

theorem completion_false (p : V → Option Bool) (hp : feasible R p)
    (a : V) (ha : p a = some false) : ¬ completion R p a := by
  rintro ⟨u, hu, h⟩
  exact hp u a hu ha h

-- A feasible partial assignment is recovered from its canonical completion
-- and a mask telling which elements were originally assigned.
theorem completion_mask_injective (p q : V → Option Bool)
    (refl : ∀ a, R a a) (hp : feasible R p) (hq : feasible R q)
    (hm : ∀ a, (p a).isSome = (q a).isSome)
    (hc : ∀ a, completion R p a ↔ completion R q a) : p = q := by
  funext a
  have h := hm a
  cases hpa : p a with
  | none =>
    cases hqa : q a <;> simp [hpa, hqa] at h ⊢
  | some b =>
    cases hqa : q a with
    | none => simp [hpa, hqa] at h
    | some c =>
      cases b <;> cases c
      · rfl
      · exact False.elim (completion_false R p hp a hpa ((hc a).mpr (completion_true R q refl a hqa)))
      · exact False.elim (completion_false R q hq a hqa ((hc a).mp (completion_true R p refl a hpa)))
      · rfl

-- Integer division used by the one-call exact reduction: strict tail < W^n.
theorem floor_decodes (Z Wn tail : Nat) (hw : 0 < Wn) (ht : tail < Wn) :
    (Z * Wn + tail) / Wn = Z := by
  rw [Nat.mul_comm Z Wn, Nat.mul_add_div hw]
  simp [Nat.div_eq_of_lt ht]

#print axioms completion_upset
#print axioms completion_true
#print axioms completion_false
#print axioms completion_mask_injective
#print axioms floor_decodes

end PosetCompletion7
