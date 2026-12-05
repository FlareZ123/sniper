import Std

namespace Sniper.Forcing

variable {V : Type} (adj : V → V → Prop)
variable (m : Nat) (actor target : Nat → V)

def ForwardWhite (i : Nat) (v : V) : Prop :=
  ∃ j, i ≤ j ∧ j < m ∧ target j = v

def ReverseWhite (i : Nat) (v : V) : Prop :=
  ∃ j, j ≤ i ∧ j < m ∧ actor j = v

def Legal (white : V → Prop) (a b : V) (allowT allowD : Prop) : Prop :=
  white b ∧
  ((a = b ∧ allowD ∧ ∀ x, adj a x → ¬ white x) ∨
   (a ≠ b ∧ adj a b ∧ (allowT ∨ ¬ white a) ∧
    ∀ x, adj a x → white x → x = b))

variable {adj m actor target}

theorem no_earlier_actor_neighbor
    (sym : ∀ a b, adj a b → adj b a)
    (uniqT : ∀ i j, i < m → j < m → target i = target j → i = j)
    (forward : ∀ i, i < m → Legal adj (ForwardWhite m target i)
      (actor i) (target i) allowT allowD)
    {i j : Nat} (hi : i < m) (hj : j < i) :
    ¬ adj (target i) (actor j) := by
  intro h
  have hjm : j < m := Nat.lt_trans hj hi
  have wh : ForwardWhite m target j (target i) := ⟨i, Nat.le_of_lt hj, hi, rfl⟩
  rcases (forward j hjm).2 with hd | hz
  · exact hd.2.2 _ (sym _ _ h) wh
  · have eq := hz.2.2.2 _ (sym _ _ h) wh
    have e := uniqT i j hi hjm eq
    omega

theorem reverse_event
    (sym : ∀ a b, adj a b → adj b a)
    (irref : ∀ a, ¬ adj a a)
    (uniqT : ∀ i j, i < m → j < m → target i = target j → i = j)
    (forward : ∀ i, i < m → Legal adj (ForwardWhite m target i)
      (actor i) (target i) allowT allowD)
    {i : Nat} (hi : i < m) :
    Legal adj (ReverseWhite m actor i) (target i) (actor i) allowT allowD := by
  refine ⟨⟨i, Nat.le_refl i, hi, rfl⟩, ?_⟩
  rcases (forward i hi).2 with hd | hz
  · left
    refine ⟨hd.1.symm, hd.2.1, ?_⟩
    intro x hxy hw
    rcases hw with ⟨j, hji, hjm, eq⟩
    by_cases h : j = i
    · subst j
      rw [← eq, hd.1] at hxy
      exact irref _ hxy
    · have hlt : j < i := by omega
      rw [← eq] at hxy
      exact no_earlier_actor_neighbor sym uniqT forward hi hlt hxy
  · right
    refine ⟨Ne.symm hz.1, sym _ _ hz.2.1, ?_, ?_⟩
    · classical
      by_cases ht : allowT
      · exact Or.inl ht
      · right
        intro hw
        rcases hw with ⟨j, hji, hjm, eq⟩
        by_cases h : j = i
        · subst j
          exact hz.1 eq
        · have hlt : j < i := by omega
          have wh : ForwardWhite m target j (actor j) :=
            ⟨i, Nat.le_of_lt hlt, hi, eq.symm⟩
          rcases (forward j hjm).2 with dj | zj
          · have e := uniqT i j hi hjm (eq.symm.trans dj.1)
            omega
          · exact (zj.2.2.1.resolve_left ht) wh
    · intro x hxy hw
      rcases hw with ⟨j, hji, hjm, eq⟩
      by_cases h : j = i
      · subst j
        exact eq.symm
      · have hlt : j < i := by omega
        rw [← eq] at hxy
        exact False.elim (no_earlier_actor_neighbor sym uniqT forward hi hlt hxy)

theorem reverse_white_after
    (uniqA : ∀ i j, i < m → j < m → actor i = actor j → i = j)
    {i : Nat} (hi : i < m) (x : V) :
    (ReverseWhite m actor i x ∧ x ≠ actor i) ↔
    ∃ j, j < i ∧ j < m ∧ actor j = x := by
  constructor
  · rintro ⟨⟨j, hji, hjm, eq⟩, hn⟩
    have hne : j ≠ i := by
      intro h; subst j; exact hn eq.symm
    exact ⟨j, by omega, hjm, eq⟩
  · rintro ⟨j, hj, hjm, eq⟩
    refine ⟨⟨j, Nat.le_of_lt hj, hjm, eq⟩, ?_⟩
    intro h
    have e := uniqA j i hjm hi (eq.trans h)
    omega

#print axioms no_earlier_actor_neighbor
#print axioms reverse_event
#print axioms reverse_white_after

end Sniper.Forcing
