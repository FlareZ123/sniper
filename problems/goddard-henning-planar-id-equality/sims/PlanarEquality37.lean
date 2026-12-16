import Std
namespace PlanarEquality37

structure Mask4 where
  a : Bool
  b : Bool
  c : Bool
  d : Bool

def Mask4.count (x : Mask4) : Nat :=
  x.a.toNat + x.b.toNat + x.c.toNat + x.d.toNat

def Mask4.disjoint (x y : Mask4) : Prop :=
  !(x.a && y.a) = true ∧ !(x.b && y.b) = true ∧
  !(x.c && y.c) = true ∧ !(x.d && y.d) = true

theorem saturated_opposite (x y : Mask4)
    (hx : x.count = 2) (hy : y.count = 2) (h : x.disjoint y) :
    x.a ≠ y.a := by
  rcases x with ⟨xa,xb,xc,xd⟩
  rcases y with ⟨ya,yb,yc,yd⟩
  cases xa <;> cases xb <;> cases xc <;> cases xd <;>
    cases ya <;> cases yb <;> cases yc <;> cases yd <;>
    simp_all [Mask4.count, Mask4.disjoint]

universe u
variable {V : Type u}

def BipartiteOn (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∃ c : V → Bool, ∀ x y, S x → S y → E x y → c x ≠ c y

theorem saturated_subgraph_bipartite (E : V → V → Prop)
    (M : V → Mask4) (hedge : ∀ x y, E x y → (M x).disjoint (M y)) :
    BipartiteOn E (fun v => (M v).count = 2) := by
  exact ⟨fun v => (M v).a, fun x y hx hy he =>
    saturated_opposite (M x) (M y) hx hy (hedge x y he)⟩

universe v
variable {A : Type u} {B : Type v}
def NB (E : A → B → Prop) (S : A → Prop) (b : B) : Prop :=
  ∃ a, S a ∧ E a b

def Close (E : A → B → Prop) (S : A → Prop) (a : A) : Prop :=
  ∀ b, E a b → NB E S b

def IDPair (E : A → B → Prop) (X : A → Prop) (Y : B → Prop) : Prop :=
  (∀ a b, X a → Y b → ¬ E a b) ∧
  (∀ a, X a ∨ ∃ b, Y b ∧ E a b) ∧
  (∀ b, Y b ∨ ∃ a, X a ∧ E a b)

theorem subset_close (E : A → B → Prop) (S : A → Prop) (a : A) (ha : S a) :
    Close E S a := fun b h => ⟨a,ha,h⟩

theorem closed_neighborhood (E : A → B → Prop) (S : A → Prop) (b : B) :
    NB E (Close E S) b ↔ NB E S b := by
  constructor
  · rintro ⟨a,ha,hab⟩
    exact ha b hab
  · rintro ⟨a,ha,hab⟩
    exact ⟨a,subset_close E S a ha,hab⟩

theorem closure_gives_id (E : A → B → Prop) (S : A → Prop) :
    IDPair E (Close E S) (fun b => ¬ NB E S b) := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro a b ha hb he
    exact hb (ha b he)
  · intro a
    by_cases h : Close E S a
    · exact Or.inl h
    · right
      apply Classical.byContradiction
      intro hn
      apply h
      intro b he
      apply Classical.byContradiction
      intro hnb
      exact hn ⟨b,hnb,he⟩
  · intro b
    by_cases h : NB E S b
    · right
      exact (closed_neighborhood E S b).2 h
    · exact Or.inl h

theorem id_is_closure (E : A → B → Prop) (X : A → Prop) (Y : B → Prop)
    (h : IDPair E X Y) :
    (∀ a, X a ↔ Close E X a) ∧ (∀ b, Y b ↔ ¬ NB E X b) := by
  classical
  have hy : ∀ b, Y b ↔ ¬ NB E X b := by
    intro b
    constructor
    · intro hb ⟨a,ha,he⟩
      exact h.1 a b ha hb he
    · intro hb
      rcases h.2.2 b with hY | hN
      · exact hY
      · exact False.elim (hb hN)
  refine ⟨?_, hy⟩
  intro a
  constructor
  · exact subset_close E X a
  · intro ha
    rcases h.2.1 a with hX | ⟨b,hb,he⟩
    · exact hX
    · exact False.elim ((hy b).1 hb (ha b he))

#print axioms saturated_opposite
#print axioms saturated_subgraph_bipartite
#print axioms subset_close
#print axioms closed_neighborhood
#print axioms closure_gives_id
#print axioms id_is_closure
end PlanarEquality37
