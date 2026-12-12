import Std

/-! Literal circuit lifting for contraction. The only required independence
axiom is hereditary independence, and contraction by e is defined by
independence after adjoining e. Ground-set subsets are predicates. -/
namespace CircuitLift38
abbrev Subset (α : Type) := α → Prop

def incl {α : Type} (a b : Subset α) : Prop := ∀ x, a x → b x

def proper {α : Type} (a b : Subset α) : Prop := incl a b ∧ ∃ x, b x ∧ ¬a x

def add {α : Type} (e : α) (a : Subset α) : Subset α := fun x => a x ∨ x = e

def remove {α : Type} (e : α) (a : Subset α) : Subset α := fun x => a x ∧ x ≠ e

def circuit {α : Type} (I : Subset α → Prop) (a : Subset α) : Prop :=
  ¬I a ∧ ∀ b, proper b a → I b

def contract {α : Type} (I : Subset α → Prop) (e : α) : Subset α → Prop :=
  fun a => I (add e a)

def hereditary {α : Type} (I : Subset α → Prop) : Prop :=
  ∀ a b, incl a b → I b → I a

theorem incl_add {α : Type} (e : α) (a : Subset α) : incl a (add e a) := by
  intro x hx; exact Or.inl hx

theorem dependent_lift {α : Type} (I : Subset α → Prop) (e : α) (a : Subset α)
    (hh : hereditary I) (hc : circuit (contract I e) a) (hn : ¬I a) : circuit I a := by
  refine ⟨hn, ?_⟩
  intro b hb
  exact hh b (add e b) (incl_add e b) (hc.2 b hb)

theorem independent_lift {α : Type} (I : Subset α → Prop) (e : α) (a : Subset α)
    (hh : hereditary I) (hc : circuit (contract I e) a) (hi : I a) (he : ¬a e) :
    circuit I (add e a) := by
  refine ⟨hc.1, ?_⟩
  intro b hb
  by_cases heb : b e
  · have hproper : proper (remove e b) a := by
      constructor
      · intro x hx
        rcases hb.1 x hx.1 with h | h
        · exact h
        · exact False.elim (hx.2 h)
      · obtain ⟨x,hx,hnb⟩ := hb.2
        rcases hx with h | h
        · exact ⟨x,h,fun hr => hnb hr.1⟩
        · subst x; exact False.elim (hnb heb)
    have hb' : b = add e (remove e b) := by
      funext x; apply propext
      constructor
      · intro hx; by_cases h : x=e
        · exact Or.inr h
        · exact Or.inl ⟨hx,h⟩
      · intro hx; rcases hx with h | h
        · exact h.1
        · subst x; exact heb
    rw [hb']
    exact hc.2 _ hproper
  · apply hh b a ?_ hi
    intro x hx
    rcases hb.1 x hx with h | h
    · exact h
    · subst x; exact False.elim (heb hx)

open Classical in
noncomputable def lift {α : Type} (I : Subset α → Prop) (e : α) (a : Subset α) : Subset α :=
  if I a then add e a else a

theorem lift_circuit {α : Type} (I : Subset α → Prop) (e : α) (a : Subset α)
    (hh : hereditary I) (hc : circuit (contract I e) a) (he : ¬a e) : circuit I (lift I e a) := by
  classical
  unfold lift
  split
  · exact independent_lift I e a hh hc ‹I a› he
  · exact dependent_lift I e a hh hc ‹¬I a›

theorem remove_lift {α : Type} (I : Subset α → Prop) (e : α) (a : Subset α)
    (he : ¬a e) : remove e (lift I e a) = a := by
  classical
  unfold lift
  split <;> funext x <;> apply propext <;> constructor
  · intro hx; rcases hx.1 with h | h
    · exact h
    · exact False.elim (hx.2 h)
  · intro hx; refine ⟨Or.inl hx,?_⟩; intro h; subst x; exact he hx
  · exact fun h => h.1
  · intro hx; refine ⟨hx,?_⟩; intro h; subst x; exact he hx

theorem lift_injective {α : Type} (I : Subset α → Prop) (e : α) (a b : Subset α)
    (ha : ¬a e) (hb : ¬b e) (h : lift I e a = lift I e b) : a = b := by
  rw [← remove_lift I e a ha, ← remove_lift I e b hb, h]

#print axioms dependent_lift
#print axioms independent_lift
#print axioms lift_circuit
#print axioms remove_lift
#print axioms lift_injective
end CircuitLift38
