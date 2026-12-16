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
      have hbeq : b = a := hmin b hbU hba
      exact hbeq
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

def VecLE (a b : Nat -> Nat) : Prop :=
  forall i, a i <= b i

def LightConflict (e a b : Nat -> Nat) : Prop :=
  forall i, e i <= (e i - a i) + (e i - b i)

def HeavyLightConflict (e h b : Nat -> Nat) : Prop :=
  forall i, e i <= h i + (e i - b i)

theorem light_conflict_iff_sum_le (e a b : Nat -> Nat)
    (ha : VecLE a e) (hb : VecLE b e) :
    LightConflict e a b ↔ forall i, a i + b i <= e i := by
  constructor
  · intro h i
    have h1 := h i
    have h2 := ha i
    have h3 := hb i
    omega
  · intro h i
    have h1 := h i
    have h2 := ha i
    have h3 := hb i
    omega

theorem light_ordinary_upward (e a b : Nat -> Nat)
    (ha : VecLE a e) (hb : VecLE b e) (hab : VecLE a b)
    (ordinary : ¬ LightConflict e a a) : ¬ LightConflict e b b := by
  intro h
  apply ordinary
  apply (light_conflict_iff_sum_le e a a ha ha).2
  intro i
  have hsum := (light_conflict_iff_sum_le e b b hb hb).1 h i
  have hle := hab i
  omega

theorem light_compatible_upward (e a a' b b' : Nat -> Nat)
    (ha : VecLE a e) (ha' : VecLE a' e)
    (hb : VecLE b e) (hb' : VecLE b' e)
    (hab : VecLE a b) (ha'b' : VecLE a' b')
    (compatible : ¬ LightConflict e a a') :
    ¬ LightConflict e b b' := by
  intro h
  apply compatible
  apply (light_conflict_iff_sum_le e a a' ha ha').2
  intro i
  have hsum := (light_conflict_iff_sum_le e b b' hb hb').1 h i
  have h1 := hab i
  have h2 := ha'b' i
  omega

theorem heavy_light_conflict_iff_upper (e h b : Nat -> Nat)
    (hh : VecLE h e) (hb : VecLE b e) :
    HeavyLightConflict e h b ↔ VecLE b h := by
  constructor
  · intro conflict i
    have hc := conflict i
    have hh' := hh i
    have hb' := hb i
    omega
  · intro upper i
    have hu := upper i
    have hh' := hh i
    have hb' := hb i
    omega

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
#print axioms light_conflict_iff_sum_le
#print axioms light_ordinary_upward
#print axioms light_compatible_upward
#print axioms heavy_light_conflict_iff_upper
#print axioms minimal_antichain
#print axioms chain_meets_antichain_at_most_one

end OrientationAntichain143
