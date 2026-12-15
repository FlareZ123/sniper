import Init

universe u v

theorem pairwise_disjoint_masks_iff_function
    {A : Type u} {B : Type v} [Nonempty A] (M : A -> B -> Prop) :
    (forall a1 a2 b, Not (a1 = a2) -> M a1 b -> M a2 b -> False) <->
    exists f : B -> A, forall a b, M a b -> f b = a := by
  constructor
  · intro h
    classical
    let default : A := Classical.choice (inferInstance : Nonempty A)
    let f : B -> A := fun b =>
      if hb : exists a, M a b then Classical.choose hb else default
    refine Exists.intro f ?_
    intro a b hab
    have hb : exists a', M a' b := Exists.intro a hab
    have heq : Classical.choose hb = a := by
      apply Classical.byContradiction
      intro hne
      exact h (Classical.choose hb) a b hne (Classical.choose_spec hb) hab
    simp [f, hb, heq]
  · intro h
    cases h with
    | intro f hf =>
      intro a1 a2 b hne h1 h2
      have e1 : f b = a1 := hf a1 b h1
      have e2 : f b = a2 := hf a2 b h2
      exact hne (e1.symm.trans e2)
