import Std
namespace OrbitTiling85

structure GroupData (A : Type) where
  add : A → A → A
  sub : A → A → A
  sub_add : ∀ a b, add (sub a b) b = a
  add_sub : ∀ a b, sub (add a b) b = a
  add_comm : ∀ a b, add a b = add b a

abbrev Exact {A : Type} (G : GroupData A) (O T : A → Prop) : Prop :=
  ∀ x : A, ∃ o t : A, O o ∧ T t ∧ G.add o t = x ∧
    ∀ o' t', O o' → T t' → G.add o' t' = x → o' = o ∧ t' = t

structure Projection {A B : Type} (G : GroupData A) (H : GroupData B) where
  pi : A → B
  sec : B → A
  right_inverse : ∀ b, pi (sec b) = b
  map_add : ∀ a b, pi (G.add a b) = H.add (pi a) (pi b)

theorem GroupData.cancel_right {A : Type} (G : GroupData A) {a b c : A}
    (h : G.add a c = G.add b c) : a = b := by
  have h' := congrArg (fun x => G.sub x c) h
  simpa only [G.add_sub] using h'

theorem GroupData.cancel_left {A : Type} (G : GroupData A) {a b c : A}
    (h : G.add c a = G.add c b) : a = b := by
  apply G.cancel_right (c := c)
  rw [G.add_comm a c, G.add_comm b c]
  exact h

theorem Projection.map_sub {A B : Type} {G : GroupData A} {H : GroupData B}
    (P : Projection G H) (a b : A) : P.pi (G.sub a b) = H.sub (P.pi a) (P.pi b) := by
  apply H.cancel_right (c := P.pi b)
  rw [← P.map_add, G.sub_add, H.sub_add]

theorem GroupData.sub_add_left {A : Type} (G : GroupData A) (a b : A) :
    G.add b (G.sub a b) = a := by rw [G.add_comm, G.sub_add]

theorem lift_full {A B : Type} (G : GroupData A) (H : GroupData B)
    (P : Projection G H) (O : A → Prop) (Oq Tq : B → Prop)
    (full : ∀ a, O a ↔ Oq (P.pi a)) (tile : Exact H Oq Tq) :
    Exact G O (fun t => ∃ tq, Tq tq ∧ t = P.sec tq) := by
  intro x
  obtain ⟨oq, tq, hoq, htq, hsum, hu⟩ := tile (P.pi x)
  let t := P.sec tq
  let o := G.sub x t
  have htpi : P.pi t = tq := P.right_inverse tq
  have hopi : P.pi o = oq := by
    apply H.cancel_right (c := tq)
    calc
      H.add (P.pi o) tq = P.pi (G.add o t) := by rw [P.map_add, htpi]
      _ = P.pi x := by rw [G.sub_add]
      _ = H.add oq tq := hsum.symm
  refine ⟨o, t, (full o).mpr (by simpa only [hopi] using hoq), ⟨tq, htq, rfl⟩, G.sub_add x t, ?_⟩
  intro o' t' ho' ht' h'
  obtain ⟨tq', htq', hsec⟩ := ht'
  have htpi' : P.pi t' = tq' := by rw [hsec, P.right_inverse]
  have hsum' : H.add (P.pi o') tq' = P.pi x := by
    rw [← htpi', ← P.map_add, h']
  obtain ⟨_, eqtq⟩ := hu (P.pi o') tq' ((full o').mp ho') htq' hsum'
  have eqt : t' = t := by rw [hsec, eqtq]
  refine ⟨?_, eqt⟩
  apply G.cancel_right (c := t)
  have h1 : G.add o' t = x := by rw [← eqt, h']
  exact h1.trans (G.sub_add x t).symm

theorem lift_single {A B : Type} (G : GroupData A) (H : GroupData B)
    (P : Projection G H) (O : A → Prop) (Oq Tq : B → Prop)
    (image : ∀ a, O a → Oq (P.pi a))
    (single : ∀ b, Oq b → ∃ a, O a ∧ P.pi a = b ∧
      ∀ a', O a' → P.pi a' = b → a' = a)
    (tile : Exact H Oq Tq) : Exact G O (fun t => Tq (P.pi t)) := by
  intro x
  obtain ⟨oq, tq, hoq, htq, hsum, hu⟩ := tile (P.pi x)
  obtain ⟨o, ho, hopi, huo⟩ := single oq hoq
  let t := G.sub x o
  have htpi : P.pi t = tq := by
    apply H.cancel_right (c := oq)
    calc
      H.add (P.pi t) oq = P.pi (G.add t o) := by rw [P.map_add, hopi]
      _ = P.pi x := by rw [G.sub_add]
      _ = H.add tq oq := by rw [H.add_comm tq oq, hsum]
  refine ⟨o, t, ho, (by simpa only [htpi] using htq), G.sub_add_left x o, ?_⟩
  intro o' t' ho' ht' h'
  have hsum' : H.add (P.pi o') (P.pi t') = P.pi x := by rw [← P.map_add, h']
  obtain ⟨eqoq, _⟩ := hu (P.pi o') (P.pi t') (image o' ho') ht' hsum'
  have eqo : o' = o := huo o' ho' eqoq
  refine ⟨eqo, ?_⟩
  apply G.cancel_left (c := o)
  have h1 : G.add o t' = x := by rw [← eqo, h']
  exact h1.trans (G.sub_add_left x o).symm

inductive FlagTiling : {A : Type} → GroupData A → (A → Prop) → Prop where
  | base {A : Type} (G : GroupData A) (O : A → Prop) (T : A → Prop)
      (tile : Exact G O T) : FlagTiling G O
  | full {A B : Type} (G : GroupData A) (H : GroupData B)
      (P : Projection G H) (O : A → Prop) (Oq : B → Prop)
      (fiber : ∀ a, O a ↔ Oq (P.pi a)) (prev : FlagTiling H Oq) : FlagTiling G O
  | single {A B : Type} (G : GroupData A) (H : GroupData B)
      (P : Projection G H) (O : A → Prop) (Oq : B → Prop)
      (image : ∀ a, O a → Oq (P.pi a))
      (fiber : ∀ b, Oq b → ∃ a, O a ∧ P.pi a = b ∧
        ∀ a', O a' → P.pi a' = b → a' = a)
      (prev : FlagTiling H Oq) : FlagTiling G O

theorem exact_of_flag {A : Type} (G : GroupData A) (O : A → Prop)
    (h : FlagTiling G O) : ∃ T : A → Prop, Exact G O T := by
  induction h with
  | base _ _ T tile => exact ⟨T, tile⟩
  | full G H P O Oq fiber _ ih =>
    obtain ⟨Tq, tile⟩ := ih
    exact ⟨_, lift_full G H P O Oq Tq fiber tile⟩
  | single G H P O Oq image fiber _ ih =>
    obtain ⟨Tq, tile⟩ := ih
    exact ⟨_, lift_single G H P O Oq Tq image fiber tile⟩

#print axioms lift_full
#print axioms lift_single
#print axioms exact_of_flag
end OrbitTiling85
