import Std

namespace C6LeafSupport74

def P5 (E : Nat -> Nat -> Prop) (a b : Nat) : Prop :=
  exists x y z w, E a x /\ E x y /\ E y z /\ E z w /\ E w b /\ [a,x,y,z,w,b].Nodup

def C6Free (E : Nat -> Nat -> Prop) : Prop :=
  forall a b c d e f, [a,b,c,d,e,f].Nodup ->
    E a b -> E b c -> E c d -> E d e -> E e f -> E f a -> False

/-- A leaf support cannot neighbor a degree-two core vertex in a C6-saturated graph.
The leaf-to-opposite-neighbor five-path, together with the degree-two shortcut,
would form a simple six-cycle. -/
theorem leaf_support_not_adjacent_degree_two
    (E : Nat -> Nat -> Prop)
    (sym : forall a b, E a b -> E b a)
    (free : C6Free E)
    (sat : forall a b, Not (E a b) -> P5 E a b)
    (a u v ell : Nat)
    (leaf_only : forall z, E ell z -> z = a)
    (ua : E u a) (uv : E u v)
    (u_ne_a : u ≠ a) (u_ne_v : u ≠ v) (a_ne_v : a ≠ v)
    (u_degree_two : forall z, E u z -> z = a \/ z = v)
    : False := by
  have ell_not_v : Not (E ell v) := by
    intro hev
    have hv := leaf_only v hev
    subst v
    exact a_ne_v rfl
  obtain ⟨x,y,z,w,h1,h2,h3,h4,h5,hn⟩ := sat ell v ell_not_v
  have hx : x = a := leaf_only x h1
  subst x
  have hu_not_y : u ≠ y := by
    intro huy
    subst y
    have hz := u_degree_two z h3
    rcases hz with hz | hz <;> simp_all
  have hu_not_z : u ≠ z := by
    intro huz
    subst z
    have hy := u_degree_two y (sym _ _ h3)
    rcases hy with hy | hy <;> simp_all
  have hu_not_w : u ≠ w := by
    intro huw
    subst w
    have hz := u_degree_two z (sym _ _ h4)
    rcases hz with hz | hz <;> simp_all
  apply free a u v w z y
  · simp [List.nodup_cons] at hn ⊢
    grind
  · exact sym _ _ ua
  · exact uv
  · exact sym _ _ h5
  · exact sym _ _ h4
  · exact sym _ _ h3
  · exact sym _ _ h2

/-- The zero-slack equation forces a B adjacent to a high C to be leafed. -/
theorem regular_high_B_has_leaf (b h l : Nat)
    (regular : b + h = l) (high : 1 ≤ h) : 1 ≤ l := by omega

#print axioms leaf_support_not_adjacent_degree_two
#print axioms regular_high_B_has_leaf

end C6LeafSupport74
