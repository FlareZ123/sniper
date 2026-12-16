import Std

/-! Abstract one-hole exchange lemma for the literal parking priority.
    No assumptions on the free-set predicate beyond those stated. -/
namespace NaplesDefect102

/-- The order ranks eligible spots: preference, decreasing eligible left,
    then increasing right.  `none` is an ineligible spot. -/
def priority (a r z : Nat) : Option Nat :=
  if z ≤ a then
    if a-z ≤ r then some (a-z) else none
  else some (r + (z-a))

theorem priority_injective {a r x y u : Nat}
    (hx : priority a r x = some u) (hy : priority a r y = some u) : x = y := by
  unfold priority at hx hy
  split at hx <;> split at hy
  · split at hx <;> split at hy <;> simp_all <;> omega
  · split at hx <;> simp_all <;> omega
  · split at hy <;> simp_all <;> omega
  · simp_all <;> omega

theorem decrement_excludes_exactly (a r z : Nat) (hr : 0 < r) :
    priority a (r-1) z = none ↔
    priority a r z = none ∨ (z ≤ a ∧ a-z = r) := by
  unfold priority
  split <;> simp_all <;> omega

variable {α : Type}

def Best (F : α → Prop) (better : α → α → Prop) (p : α) : Prop :=
  F p ∧ ∀ q, F q → q ≠ p → better p q

def Drop (F : α → Prop) (p : α) : α → Prop := fun z => F z ∧ z ≠ p

def Swap (F : α → Prop) (x y : α) : α → Prop :=
  fun z => (F z ∧ z ≠ y) ∨ z = x

/-- A common choice remains best amongst all old surviving candidates.
    Only the newly inserted candidate can displace it. -/
theorem choice_common_or_inserted {F : α → Prop} {better : α → α → Prop}
    {p q x y : α} (asym : ∀ a b, better a b → better b a → False)
    (hp : Best F better p) (hq : Best (Swap F x y) better q)
    (hpy : p ≠ y) : q = p ∨ q = x := by
  classical
  by_cases hqp : q = p
  · exact Or.inl hqp
  by_cases hqx : q = x
  · exact Or.inr hqx
  exfalso
  have hqF : F q := by
    rcases hq.1 with h | h
    · exact h.1
    · exact False.elim (hqx h)
  have hpSwap : Swap F x y p := Or.inl ⟨hp.1,hpy⟩
  exact asym p q (hp.2 q hqF hqp) (hq.2 p hpSwap (Ne.symm hqp))

/-- If the removed candidate was the best, a surviving second-best candidate
    can only be displaced by the inserted candidate. -/
theorem choice_second_or_inserted {F : α → Prop} {better : α → α → Prop}
    {s q x y : α} (asym : ∀ a b, better a b → better b a → False)
    (hs : Best (Drop F y) better s) (hq : Best (Swap F x y) better q) :
    q = s ∨ q = x := by
  classical
  by_cases hqs : q = s
  · exact Or.inl hqs
  by_cases hqx : q = x
  · exact Or.inr hqx
  exfalso
  have hqF : Drop F y q := by
    rcases hq.1 with h | h
    · exact h
    · exact False.elim (hqx h)
  exact asym s q (hs.2 q hqF hqs) (hq.2 s (Or.inl hs.1) (Ne.symm hqs))

/-- If there was no second eligible candidate, only the inserted one can
    remain. (For parking, insert it only if it is eligible.) -/
theorem no_second {F : α → Prop} {x y q : α}
    (h : ∀ z, ¬ Drop F y z) (hq : Swap F x y q) : q = x := by
  rcases hq with hq | hq
  · exact False.elim (h q hq)
  · exact hq

/-- Both processes park at the same common spot. -/
theorem transfer_common {F : α → Prop} {x y p : α}
    (hpx : p ≠ x) (_hpy : p ≠ y) :
    Drop (Swap F x y) p = Swap (Drop F p) x y := by
  funext z
  apply propext
  unfold Drop Swap
  constructor
  · rintro ⟨hz,hzp⟩
    rcases hz with h | h
    · exact Or.inl ⟨⟨h.1,hzp⟩,h.2⟩
    · exact Or.inr h
  · rintro (⟨⟨hz,hzp⟩,hzy⟩ | h)
    · exact ⟨Or.inl ⟨hz,hzy⟩,hzp⟩
    · subst z
      exact ⟨Or.inr rfl,Ne.symm hpx⟩

/-- Altered process takes the extra hole; original takes a common spot. -/
theorem transfer_inserted {F : α → Prop} {x y p : α}
    (hx : ¬ F x) (hp : F p) (hpy : p ≠ y) :
    Drop (Swap F x y) x = Swap (Drop F p) p y := by
  classical
  funext z
  apply propext
  unfold Drop Swap
  constructor
  · rintro ⟨hz,hzx⟩
    rcases hz with h | h
    · by_cases hzp : z=p
      · exact Or.inr hzp
      · exact Or.inl ⟨⟨h.1,hzp⟩,h.2⟩
    · exact False.elim (hzx h)
  · rintro (⟨⟨hz,hzp⟩,hzy⟩ | h)
    · exact ⟨Or.inl ⟨hz,hzy⟩,fun e => hx (e ▸ hz)⟩
    · subst z
      exact ⟨Or.inl ⟨hp,hpy⟩,fun e => hx (e ▸ hp)⟩

/-- The two holes are exchanged back, giving identical free sets. -/
theorem transfer_coalesce {F : α → Prop} {x y : α} (hx : ¬ F x) :
    Drop (Swap F x y) x = Drop F y := by
  funext z
  apply propext
  unfold Drop Swap
  constructor
  · rintro ⟨(h | h),hzx⟩
    · exact h
    · exact False.elim (hzx h)
  · intro h
    exact ⟨Or.inl h,fun e => hx (e ▸ h.1)⟩

/-- Original takes the removed hole and altered takes the second-best spot. -/
theorem transfer_second {F : α → Prop} {x y s : α} (hsx : s ≠ x) :
    Drop (Swap F x y) s = Swap (Drop F y) x s := by
  funext z
  apply propext
  unfold Drop Swap
  constructor
  · rintro ⟨(h | h),hzs⟩
    · exact Or.inl ⟨h,hzs⟩
    · exact Or.inr h
  · rintro (⟨h,hzs⟩ | h)
    · exact ⟨Or.inl h,hzs⟩
    · subst z
      exact ⟨Or.inr rfl,Ne.symm hsx⟩

#print axioms priority_injective
#print axioms decrement_excludes_exactly
#print axioms choice_common_or_inserted
#print axioms choice_second_or_inserted
#print axioms no_second
#print axioms transfer_common
#print axioms transfer_inserted
#print axioms transfer_coalesce
#print axioms transfer_second
end NaplesDefect102
