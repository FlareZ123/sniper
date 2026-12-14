import Std

namespace OrientationAntichain143
variable {Alpha : Type}
def upperClosure (r : Alpha -> Alpha -> Prop) (J : List Alpha) (b : Alpha) : Prop :=
  exists a, a ∈ J /\ r a b
def minimalIn (r : Alpha -> Alpha -> Prop) (U : Alpha -> Prop) (a : Alpha) : Prop :=
  U a /\ forall b, U b -> r b a -> b = a
def minimalInList (r : Alpha -> Alpha -> Prop) (J : List Alpha) (a : Alpha) : Prop :=
  a ∈ J /\ forall b, b ∈ J -> r b a -> b = a
theorem minimal_upperClosure_iff (r : Alpha -> Alpha -> Prop)
    (refl : forall x, r x x)
    (trans : forall {a b c}, r a b -> r b c -> r a c)
    (antisymm : forall {a b}, r a b -> r b a -> a = b)
    (J : List Alpha) (a : Alpha) :
    minimalIn r (upperClosure r J) a ↔ minimalInList r J a := by
  constructor
  · intro h
    rcases h with ⟨hU, hmin⟩
    rcases hU with ⟨j, hj, hja⟩
    have hEq : j = a := hmin j ⟨j, hj, refl j⟩ hja
    constructor
    · simpa [hEq] using hj
    · intro b hb hba
      have hbU : upperClosure r J b := ⟨b, hb, refl b⟩
      exact hmin b hbU hba
  · intro h
    rcases h with ⟨ha, hmin⟩
    constructor
    · exact ⟨a, ha, refl a⟩
    · intro b hbU hba
      rcases hbU with ⟨j, hj, hjb⟩
      have hja : r j a := trans hjb hba
      have hEq : j = a := hmin j hj hja
      have hab : r a b := by simpa [hEq] using hjb
      exact (antisymm (a := a) (b := b) hab hba).symm
theorem minimal_antichain (r : Alpha -> Alpha -> Prop) (U : Alpha -> Prop)
    {a b : Alpha} (ha : minimalIn r U a) (hb : minimalIn r U b) (hab : r a b) : a = b := by
  exact hb.2 a ha.1 hab
theorem chain_meets_antichain_at_most_one (r : Alpha -> Alpha -> Prop)
    (A C : List Alpha)
    (chain : forall a, a ∈ C -> forall b, b ∈ C -> r a b \/ r b a)
    (anti : forall a, a ∈ A -> forall b, b ∈ A -> r a b -> a = b) :
    forall a b, a ∈ A -> a ∈ C -> b ∈ A -> b ∈ C -> a = b := by
  intro a b haA haC hbA hbC
  rcases chain a haC b hbC with hab | hba
  · exact anti a haA b hbA hab
  · exact (anti b hbA a haA hba).symm
#print axioms minimal_upperClosure_iff
#print axioms minimal_antichain
#print axioms chain_meets_antichain_at_most_one
end OrientationAntichain143
