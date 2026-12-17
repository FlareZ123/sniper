import Std
namespace MarkedUnion108
open List
def ContextClosed {α : Type} (Bad : List α → Prop) : Prop :=
  ∀ w l r, Bad w → Bad (l ++ w ++ r)

theorem suffix_nested {α : Type} {a b L : List α}
    (ha : a <:+ L) (hb : b <:+ L) (h : a.length ≤ b.length) :
    a <:+ b := by
  apply List.suffix_iff_eq_drop.mpr
  calc
    a = L.drop (L.length - a.length) := List.suffix_iff_eq_drop.mp ha
    _ = b.drop (b.length - a.length) := by
      have hh := hb.length_le
      calc
        L.drop (L.length - a.length) =
            (L.drop (L.length - b.length)).drop (b.length - a.length) := by
              rw [List.drop_drop]
              congr 1
              omega
        _ = b.drop (b.length - a.length) :=
          congrArg (List.drop (b.length - a.length)) (List.suffix_iff_eq_drop.mp hb).symm

theorem prefix_nested {α : Type} {a b R : List α}
    (ha : a <+: R) (hb : b <+: R) (h : a.length ≤ b.length) :
    a <+: b := by
  apply List.prefix_iff_eq_take.mpr
  calc
    a = R.take a.length := List.prefix_iff_eq_take.mp ha
    _ = b.take a.length := by
      rw [List.prefix_iff_eq_take.mp hb, List.take_take]
      congr 1
      omega

theorem max_index {q : Nat} (hq : 0 < q) (f : Fin q → Nat) :
    ∃ i, ∀ a, f a ≤ f i := by
  let xs := (List.finRange q).map f
  cases h : xs.max? with
  | none =>
    have hnil := List.max?_eq_none_iff.mp h
    have hm : f ⟨0,hq⟩ ∈ xs := List.mem_map.mpr ⟨⟨0,hq⟩,List.mem_finRange _,rfl⟩
    rw [hnil] at hm
    simp at hm
  | some m =>
    obtain ⟨hm,hmax⟩ := List.max?_eq_some_iff.mp h
    obtain ⟨i,hi,hfi⟩ := List.mem_map.mp hm
    refine ⟨i, fun a => ?_⟩
    rw [hfi]
    exact hmax _ (List.mem_map.mpr ⟨a,List.mem_finRange _,rfl⟩)

theorem marked_union {q N : Nat} (hq : 0 < q)
    (Bad : List (Fin q) → Prop) (hclosed : ContextClosed Bad)
    (L R : List (Fin q)) (hgood : ¬ Bad (L ++ R))
    (U V : Fin q → List (Fin q))
    (hU : ∀ a, U a <:+ L) (hV : ∀ a, V a <+: R)
    (hbad : ∀ a, Bad (U a ++ [a] ++ V a))
    (hlen : ∀ a, (U a).length + (V a).length + 1 ≤ N) :
    ∃ i j : Fin q,
      ¬ Bad (U i ++ V j) ∧
      (∀ a, Bad (U i ++ [a] ++ V j)) ∧
      (U i ++ V j).length ≤ 2*(N-1) := by
  obtain ⟨i,hi⟩ := max_index hq (fun a => (U a).length)
  obtain ⟨j,hj⟩ := max_index hq (fun a => (V a).length)
  refine ⟨i,j,?_,?_,?_⟩
  · intro hb
    obtain ⟨l,hl⟩ := hU i
    obtain ⟨r,hr⟩ := hV j
    apply hgood
    rw [← hl, ← hr]
    simpa [List.append_assoc] using hclosed _ l r hb
  · intro a
    obtain ⟨l,hl⟩ := suffix_nested (hU a) (hU i) (hi a)
    obtain ⟨r,hr⟩ := prefix_nested (hV a) (hV j) (hj a)
    rw [← hl, ← hr]
    simpa [List.append_assoc] using hclosed _ l r (hbad a)
  · have h1 := hlen i
    have h2 := hlen j
    simp only [List.length_append]
    omega

#print axioms suffix_nested
#print axioms prefix_nested
#print axioms max_index
#print axioms marked_union

theorem prefix_crossing {α : Type} (a : α) (L R X post : List α)
    (h : X ++ post = L ++ [a] ++ R) :
    X <+: L ∨ ∃ V, V <+: R ∧ X = L ++ [a] ++ V := by
  induction L generalizing X with
  | nil =>
    cases X with
    | nil => exact Or.inl ⟨[], rfl⟩
    | cons x xs =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at h
      obtain ⟨rfl, htail⟩ := h
      exact Or.inr ⟨xs, ⟨post,htail⟩, rfl⟩
  | cons b ls ih =>
    cases X with
    | nil => exact Or.inl ⟨b::ls,rfl⟩
    | cons x xs =>
      simp only [List.cons_append,List.cons.injEq] at h
      obtain ⟨rfl,htail⟩ := h
      rcases ih xs htail with hp | ⟨v,hv,heq⟩
      · obtain ⟨rest,hrest⟩ := hp
        exact Or.inl ⟨rest, by simp only [List.cons_append, hrest]⟩
      · exact Or.inr ⟨v,hv,by rw [heq]; rfl⟩

theorem factor_crossing {α : Type} (a : α) (L R X pre post : List α)
    (h : pre ++ X ++ post = L ++ [a] ++ R) :
    (∃ l r, L ++ R = l ++ X ++ r) ∨
      ∃ U V, U <:+ L ∧ V <+: R ∧ X = U ++ [a] ++ V := by
  induction pre generalizing L with
  | nil =>
    simp only [List.nil_append] at h
    rcases prefix_crossing a L R X post h with hp | ⟨V,hV,hX⟩
    · obtain ⟨l,hl⟩ := hp
      exact Or.inl ⟨[],l++R,by rw [← hl]; simp [List.append_assoc]⟩
    · exact Or.inr ⟨L,V,⟨[],rfl⟩,hV,hX⟩
  | cons b ps ih =>
    cases L with
    | nil =>
      simp only [List.cons_append,List.nil_append,List.cons.injEq] at h
      exact Or.inl ⟨ps,post,by simpa using h.2.symm⟩
    | cons c ls =>
      simp only [List.cons_append,List.cons.injEq] at h
      rcases ih ls h.2 with ⟨l,r,heq⟩ | ⟨U,V,hU,hV,hX⟩
      · exact Or.inl ⟨c::l,r,by simp only [List.cons_append,heq]⟩
      · obtain ⟨p,hp⟩ := hU
        exact Or.inr ⟨U,V,⟨c::p,by simp only [List.cons_append,hp]⟩,hV,hX⟩

def FactorBad {α : Type} (F : List α → Prop) (w : List α) : Prop :=
  ∃ x l r, F x ∧ w = l ++ x ++ r

theorem factorBad_closed {α : Type} (F : List α → Prop) :
    ContextClosed (FactorBad F) := by
  intro w l r hw
  obtain ⟨x,u,v,hx,heq⟩ := hw
  refine ⟨x,l++u,v++r,hx,?_⟩
  rw [heq]
  simp [List.append_assoc]

theorem finite_marked_union {q N : Nat} (hq : 0 < q)
    (F : List (Fin q) → Prop) (hlen : ∀ x, F x → x.length ≤ N)
    (L R : List (Fin q)) (hgood : ¬ FactorBad F (L ++ R))
    (hdead : ∀ a : Fin q, FactorBad F (L ++ [a] ++ R)) :
    ∃ U V : List (Fin q), U <:+ L ∧ V <+: R ∧
      ¬ FactorBad F (U ++ V) ∧
      (∀ a : Fin q, FactorBad F (U ++ [a] ++ V)) ∧
      (U ++ V).length ≤ 2*(N-1) := by
  classical
  have hw (a : Fin q) : ∃ U V, U <:+ L ∧ V <+: R ∧
      F (U ++ [a] ++ V) ∧ U.length + V.length + 1 ≤ N := by
    obtain ⟨x,l,r,hx,heq⟩ := hdead a
    rcases factor_crossing a L R x l r heq.symm with ⟨l',r',he⟩ | ⟨U,V,hU,hV,hX⟩
    · exact False.elim (hgood ⟨x,l',r',hx,he⟩)
    · refine ⟨U,V,hU,hV, hX ▸ hx,?_⟩
      have hh := hlen x hx
      rw [hX] at hh
      simp only [List.length_append,List.length_cons,List.length_nil] at hh
      omega
  let U : Fin q → List (Fin q) := fun a => Classical.choose (hw a)
  let V : Fin q → List (Fin q) := fun a => Classical.choose (Classical.choose_spec (hw a))
  have hs (a : Fin q) : U a <:+ L ∧ V a <+: R ∧
      F (U a ++ [a] ++ V a) ∧ (U a).length + (V a).length + 1 ≤ N :=
    Classical.choose_spec (Classical.choose_spec (hw a))
  obtain ⟨i,j,hg,hd,hn⟩ := marked_union hq (FactorBad F) (factorBad_closed F) L R hgood U V
    (fun a => (hs a).1) (fun a => (hs a).2.1)
    (fun a => ⟨U a ++ [a] ++ V a,[],[],(hs a).2.2.1,by simp⟩)
    (fun a => (hs a).2.2.2)
  exact ⟨U i,V j,(hs i).1,(hs j).2.1,hg,hd,hn⟩

#print axioms prefix_crossing
#print axioms factor_crossing
#print axioms factorBad_closed
#print axioms finite_marked_union

end MarkedUnion108
