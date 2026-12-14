import Std

namespace Torso147

universe u

/-- A finite directed walk; undirected graph adjacency is a special case. -/
inductive Reach {V : Type u} (E : V → V → Prop) : V → V → Prop where
  | refl (a : V) : Reach E a a
  | tail {a b c : V} : Reach E a b → E b c → Reach E a c

/-- A nonempty walk whose internal vertices avoid the terminal predicate T. -/
inductive Segment {V : Type u} (E : V → V → Prop) (T : V → Prop) : V → V → Prop where
  | edge {a b : V} : E a b → Segment E T a b
  | tail {a b c : V} : Segment E T a b → ¬ T b → E b c → Segment E T a c

def Avoid {V : Type u} (E : V → V → Prop) (D : List V) (a b : V) : Prop :=
  E a b ∧ a ∉ D ∧ b ∉ D

def Restrict {V : Type u} (E : V → V → Prop) (T : V → Prop) (a b : V) : Prop :=
  T a ∧ T b ∧ E a b

/-- Connectivity after every deletion of fewer than k vertices.
The usual additional order condition k < |V| is kept separate. -/
def DeletionConnected {V : Type u} (E : V → V → Prop) (k : Nat) : Prop :=
  ∀ D : List V, D.Nodup → D.length < k →
    ∀ a b : V, a ∉ D → b ∉ D → Reach (Avoid E D) a b

/-- The same deletion property on the literal terminal vertices. -/
def DeletionConnectedOn {V : Type u} (E : V → V → Prop)
    (T : V → Prop) (k : Nat) : Prop :=
  ∀ D : List V, (∀ v, v ∈ D → T v) → D.Nodup → D.length < k →
    ∀ a b : V, T a → T b → a ∉ D → b ∉ D →
      Reach (Avoid (Restrict E T) D) a b

theorem segment_mono {V : Type u} {E F : V → V → Prop} {T : V → Prop}
    (h : ∀ a b, E a b → F a b) {a b : V}
    (p : Segment E T a b) : Segment F T a b := by
  induction p with
  | edge e => exact Segment.edge (h _ _ e)
  | tail _ hn e ih => exact Segment.tail ih hn (h _ _ e)

theorem segment_endpoints_avoid {V : Type u} {E : V → V → Prop}
    {T : V → Prop} {D : List V} {a b : V}
    (p : Segment (Avoid E D) T a b) : a ∉ D ∧ b ∉ D := by
  induction p with
  | edge e => exact ⟨e.2.1, e.2.2⟩
  | tail _ _ e ih => exact ⟨ih.1, e.2.2⟩

theorem reach_step_eq {V : Type u} {E : V → V → Prop} {a b c : V}
    (p : Reach E a b) (h : b=c ∨ E b c) : Reach E a c := by
  rcases h with heq | hedge
  · cases heq
    exact p
  · exact Reach.tail p hedge

/-- Keep the last terminal of a walk and its unfinished exterior segment.
Equality is permitted in the bridge so no graph self-loop is assumed. -/
theorem contraction_invariant {V : Type u} {E J : V → V → Prop}
    {T : V → Prop}
    (bridge : ∀ a b, T a → T b → Segment E T a b → a=b ∨ J a b)
    {a b : V} (ha : T a) (p : Reach E a b) :
    (T b → Reach J a b) ∧
      (¬ T b → ∃ x, T x ∧ Reach J a x ∧ Segment E T x b) := by
  induction p with
  | refl a =>
      constructor
      · intro _
        exact Reach.refl a
      · intro hn
        exact False.elim (hn ha)
  | @tail a b c _ e ih =>
      rcases Classical.em (T b) with hb | hb
      · have rab := ih.1 hb
        constructor
        · intro hc
          exact reach_step_eq rab (bridge b c hb hc (Segment.edge e))
        · intro _
          exact ⟨b, hb, rab, Segment.edge e⟩
      · obtain ⟨x, hx, rax, sxb⟩ := ih.2 hb
        have sxc := Segment.tail sxb hb e
        constructor
        · intro hc
          exact reach_step_eq rax (bridge x c hx hc sxc)
        · intro _
          exact ⟨x, hx, rax, sxc⟩

/-- Literal contraction of a finite walk between terminal vertices. -/
theorem contract_walk {V : Type u} {E J : V → V → Prop} {T : V → Prop}
    (bridge : ∀ a b, T a → T b → Segment E T a b → a=b ∨ J a b)
    {a b : V} (ha : T a) (hb : T b) (p : Reach E a b) :
    Reach J a b :=
  (contraction_invariant bridge ha p).1 hb

/-- Every graph containing all torso segments inherits deletion connectivity.
The theorem quantifies over actual deletion lists and actual graph walks;
it does not assume the desired connectivity of J. -/
theorem torso_deletion_connectivity {V : Type u} {E J : V → V → Prop}
    {T : V → Prop} {k : Nat}
    (hk : DeletionConnected E k)
    (bridge : ∀ a b, T a → T b → Segment E T a b → a=b ∨ J a b) :
    DeletionConnectedOn J T k := by
  intro D _hDT hnodup hsmall a b ha hb hDa hDb
  have p := hk D hnodup hsmall a b hDa hDb
  apply contract_walk (E := Avoid E D)
    (J := Avoid (Restrict J T) D) (T := T) ?_ ha hb p
  intro x y hx hy seg
  have segE : Segment E T x y :=
    segment_mono (fun _ _ h => h.1) seg
  have hs := segment_endpoints_avoid seg
  rcases bridge x y hx hy segE with heq | hedge
  · exact Or.inl heq
  · exact Or.inr ⟨⟨hx, hy, hedge⟩, hs.1, hs.2⟩

/-- The new terminal set has enough vertices for ordinary k-connectivity. -/
theorem terminal_order_bound (k t x : Nat) (ht : t < k)
    (hx : 2 * (k-t) ≤ x) : k+1 ≤ t+x := by
  omega

/-- Monomorphic audit wrapper; the generic theorem above remains available. -/
theorem contract_walk_mono {V : Type} {E J : V → V → Prop} {T : V → Prop}
    (bridge : ∀ a b, T a → T b → Segment E T a b → a=b ∨ J a b)
    {a b : V} (ha : T a) (hb : T b) (p : Reach E a b) :
    Reach J a b :=
  contract_walk bridge ha hb p

/-- Monomorphic wrapper for exact independent statement matching. -/
theorem torso_deletion_connectivity_mono {V : Type} {E J : V → V → Prop}
    {T : V → Prop} {k : Nat}
    (hk : DeletionConnected E k)
    (bridge : ∀ a b, T a → T b → Segment E T a b → a=b ∨ J a b) :
    DeletionConnectedOn J T k :=
  torso_deletion_connectivity hk bridge

#print axioms contract_walk
#print axioms torso_deletion_connectivity
#print axioms terminal_order_bound
#print axioms contract_walk_mono
#print axioms torso_deletion_connectivity_mono

end Torso147
