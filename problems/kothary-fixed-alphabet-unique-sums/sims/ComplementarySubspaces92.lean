import Std.Tactic

class AddGroupLike (G : Type) where
  zero : G
  add : G -> G -> G
  neg : G -> G
  add_assoc : forall a b c : G, add (add a b) c = add a (add b c)
  zero_add : forall a : G, add zero a = a
  add_zero : forall a : G, add a zero = a
  add_left_neg : forall a : G, add (neg a) a = zero
  add_comm : forall a b : G, add a b = add b a

namespace AddGroupLike
variable {G : Type} [AddGroupLike G]

theorem neg_add_self_add (a b : G) :
    add (neg a) (add a b) = b := by
  rw [← add_assoc, add_left_neg, zero_add]

theorem add_neg_right (a b : G) :
    add (add a b) (neg b) = a := by
  rw [add_assoc]
  have hb : add b (neg b) = zero := by
    rw [add_comm, add_left_neg]
  rw [hb, add_zero]
end AddGroupLike

structure AddSubgroup (G : Type) [AddGroupLike G] where
  carrier : G -> Prop
  zero_mem : carrier AddGroupLike.zero
  neg_mem : forall {x}, carrier x -> carrier (AddGroupLike.neg x)
  add_mem : forall {x y}, carrier x -> carrier y -> carrier (AddGroupLike.add x y)

namespace AddSubgroup
variable {G : Type} [AddGroupLike G]

theorem subset_union_left_or_right
    (U V H : AddSubgroup G)
    (hH : forall x, H.carrier x -> U.carrier x Or V.carrier x) :
    (forall x, H.carrier x -> U.carrier x) Or
    (forall x, H.carrier x -> V.carrier x) := by
  by_cases h : Exists (fun u => H.carrier u And U.carrier u And Not (V.carrier u))
  · cases h with
    | intro u hparts =>
      have huH : H.carrier u := hparts.1
      have huU : U.carrier u := hparts.2.1
      have huV : Not (V.carrier u) := hparts.2.2
      apply Or.inl
      intro x hxH
      cases hH x hxH with
      | inl hxU =>
        exact hxU
      | inr hxV =>
        by_contra hxNotU
        have hsumH : H.carrier (AddGroupLike.add u x) := H.add_mem huH hxH
        cases hH (AddGroupLike.add u x) hsumH with
        | inl hsumU =>
          have hnegU : U.carrier (AddGroupLike.neg u) := U.neg_mem huU
          have htmp : U.carrier (AddGroupLike.add (AddGroupLike.neg u) (AddGroupLike.add u x)) :=
            U.add_mem hnegU hsumU
          have heq : AddGroupLike.add (AddGroupLike.neg u) (AddGroupLike.add u x) = x :=
            AddGroupLike.neg_add_self_add u x
          rw [heq] at htmp
          exact hxNotU htmp
        | inr hsumV =>
          have hnegV : V.carrier (AddGroupLike.neg x) := V.neg_mem hxV
          have htmp : V.carrier (AddGroupLike.add (AddGroupLike.add u x) (AddGroupLike.neg x)) :=
            V.add_mem hsumV hnegV
          have heq : AddGroupLike.add (AddGroupLike.add u x) (AddGroupLike.neg x) = u :=
            AddGroupLike.add_neg_right u x
          rw [heq] at htmp
          exact huV htmp
  · apply Or.inr
    intro x hxH
    cases hH x hxH with
    | inl hxU =>
      by_cases hxV : V.carrier x
      · exact hxV
      · exact False.elim (h (Exists.intro x (And.intro hxH (And.intro hxU hxV)))
    | inr hxV =>
      exact hxV
end AddSubgroup
