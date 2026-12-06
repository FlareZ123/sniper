import PalettePerm38
import Lean

namespace PaletteDecoration38
open PaletteGraphModel38 PaletteFinite38 PaletteObstructions38 PaletteCut38 PalettePerm38

-- All subsets of the host, represented by predicates. The list is
-- complete and contains no two different orderings of the same subset.
noncomputable def allSets (n : Nat) : List (Fin n→Prop) :=
  uniqueList ((allSubsets (List.finRange n)).map (fun L x => x∈L))

theorem allSets_complete {n : Nat} (I : Fin n→Prop) : I∈allSets n := by
  classical
  let L := (List.finRange n).filter (fun x => decide (I x))
  rw [allSets,uniqueList_mem]
  refine List.mem_map.mpr ⟨L,filter_in_allSubsets _ _,?_⟩
  funext x; apply propext; simp [L,List.mem_finRange]

noncomputable def choices {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) {G : Graph k (Fin n) C} (S : Subgraph G) : List (Fin n→Prop) := by
  classical
  exact uniqueList ((allSets n).filter (fun I => decide (Nonempty (Placement F S I))))

theorem choices_complete {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (S : Subgraph G) (I : Fin n→Prop) :
    I∈choices F S ↔ Nonempty (Placement F S I) := by
  classical
  rw [choices,uniqueList_mem,List.mem_filter]
  simp [allSets_complete I]

theorem choices_nodup {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) {G : Graph k (Fin n) C} (S : Subgraph G) : (choices F S).Nodup := uniqueList_nodup _

-- Two core copies have equal-size isolate-choice fibers. This is a
-- bijection at the level of selected vertex sets, not embeddings.
theorem choices_transport_perm {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} {S T : Subgraph G}
    (p : ColorPerm G.vertexColor) (hp : ∀ x, S.verts x ↔ T.verts (p.f x)) :
    ((choices F S).map (transportSet p)).Perm (choices F T) := by
  have hd : ((choices F S).map (transportSet p)).Nodup := nodup_map_on _ _ (choices_nodup F S) (by
    intro I _ J _ h
    have he := congrArg (transportSet p.symm) h
    simpa only [transportSet_symm] using he)
  apply (List.perm_ext_iff_of_nodup hd (choices_nodup F T)).mpr
  intro J
  constructor
  · intro hm
    obtain ⟨I,hI,he⟩ := List.mem_map.mp hm
    obtain ⟨z⟩ := (choices_complete S I).mp hI
    rw [←he]
    exact (choices_complete T _).mpr (transportPlacement z p hp)
  · intro hm
    obtain ⟨z⟩ := (choices_complete T J).mp hm
    exact List.mem_map.mpr ⟨transportSet p.symm J,(choices_complete S _).mpr
      (transportPlacement z p.symm (core_match_inverse p hp)),transportSet_symm' p J⟩

theorem choices_length_constant {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} {S T : Subgraph G}
    (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T) :
    (choices F S).length=(choices F T).length := by
  obtain ⟨p,hp⟩ := match_core_sets ws wt
  simpa only [List.length_map] using (choices_transport_perm (F:=F) p hp).length_eq

noncomputable def markedChoices {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) {G : Graph k (Fin n) C} (S : Subgraph G) (x : Fin n) : Nat := by
  classical
  exact (choices F S).countP (fun I => decide (I x))

-- Missing vertices of the same color have equal-size marked fibers
-- in ANY two core copies that omit the respective vertices.
theorem marked_constant {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} {S T : Subgraph G}
    (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T) (x y : Fin n)
    (hx : ¬S.verts x) (hy : ¬T.verts y) (hc : G.vertexColor x=G.vertexColor y) :
    markedChoices F S x=markedChoices F T y := by
  classical
  obtain ⟨p,hp,hxy⟩ := match_core_sets_marked ws wt x y hx hy hc
  have h := (choices_transport_perm (F:=F) p hp).countP_eq (fun I => decide (I y))
  rw [List.countP_map] at h
  have hgy : p.g y=x := by rw [←hxy,p.left]
  have he : ∀ I : Fin n→Prop, transportSet p I y ↔ I x := by intro I; unfold transportSet; rw [hgy]
  unfold markedChoices
  rw [←h]
  apply List.countP_congr
  intro I _; simp only [Function.comp_apply,decide_eq_true_eq]; exact (he I).symm

theorem marked_zero_if_no_isolates_of_color {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (S : Subgraph G) (x : Fin n)
    (h : ∀ u : IsolateVertex F, F.vertexColor u.val≠G.vertexColor x) : markedChoices F S x=0 := by
  classical
  unfold markedChoices
  apply List.countP_eq_zero.mpr
  intro I hI hx
  obtain ⟨z⟩ := (choices_complete S I).mp hI
  obtain ⟨u,hu⟩ := (z.image x).mp (of_decide_eq_true hx)
  exact h u ((z.color u).symm.trans (congrArg G.vertexColor hu))

noncomputable def decoratedCopies {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) (G : Graph k (Fin n) C) : List (Subgraph G) :=
  (allCopies F.core G).flatMap (fun S => (choices F S).map S.augment)

theorem decoratedCopies_complete {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (S : Subgraph G) :
    S∈decoratedCopies F G ↔ IsCopy F G S := by
  constructor
  · intro h
    obtain ⟨T,hT,h⟩ := List.mem_flatMap.mp h
    obtain ⟨I,hI,he⟩ := List.mem_map.mp h
    obtain ⟨w⟩ := (mem_allCopies T).mp hT
    obtain ⟨z⟩ := (choices_complete T I).mp hI
    rw [←he]
    exact augment_isCopy w z
  · intro h
    obtain ⟨d,hd,_⟩ := (isCopy_iff_unique_decoration S).mp h
    exact List.mem_flatMap.mpr ⟨d.core,(mem_allCopies _).mpr d.coreCopy,
      List.mem_map.mpr ⟨d.isolates,(choices_complete _ _).mpr d.placement,hd⟩⟩

theorem flatMap_nodup_on {α β : Type} (L : List α) (f : α→List β)
    (hd : L.Nodup) (hf : ∀ x∈L, (f x).Nodup)
    (hi : ∀ x∈L, ∀ y∈L, ∀ z, z∈f x → z∈f y → x=y) : (L.flatMap f).Nodup := by
  induction L with
  | nil => simp
  | cons x L ih =>
    obtain ⟨hx,hL⟩ := List.nodup_cons.mp hd
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨hf x (by simp),ih hL (fun y hy => hf y (List.mem_cons_of_mem _ hy))
      (fun a ha b hb => hi a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb)),?_⟩
    intro a ha b hb he
    subst b
    obtain ⟨y,hy,h⟩ := List.mem_flatMap.mp hb
    have hxy := hi x (by simp) y (List.mem_cons_of_mem _ hy) a ha h
    exact hx (hxy ▸ hy)

theorem decoratedCopies_nodup {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) (G : Graph k (Fin n) C) : (decoratedCopies F G).Nodup := by
  apply flatMap_nodup_on _ _ (allCopies_nodup F.core G)
  · intro S hS
    apply nodup_map_on _ _ (choices_nodup F S)
    intro I hI J hJ he
    let d : Decoration F G := ⟨S,(mem_allCopies _).mp hS,I,(choices_complete S I).mp hI⟩
    let e : Decoration F G := ⟨S,(mem_allCopies _).mp hS,J,(choices_complete S J).mp hJ⟩
    exact congrArg Decoration.isolates (d.augment_injective e he)
  · intro S hS T hT R hR hR'
    obtain ⟨I,hI,he⟩ := List.mem_map.mp hR
    obtain ⟨J,hJ,hf⟩ := List.mem_map.mp hR'
    let d : Decoration F G := ⟨S,(mem_allCopies _).mp hS,I,(choices_complete S I).mp hI⟩
    let e : Decoration F G := ⟨T,(mem_allCopies _).mp hT,J,(choices_complete T J).mp hJ⟩
    exact congrArg Decoration.core (d.augment_injective e (he.trans hf.symm))

-- Exact fiber weight: all isolate choices contribute if the marked
-- vertex is already in the core; otherwise precisely its marked choices.
noncomputable def fiberWeight {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) {G : Graph k (Fin n) C} (S : Subgraph G) (x : Fin n) : Nat := by
  classical
  exact if S.verts x then (choices F S).length else markedChoices F S x

theorem fiber_count {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) {G : Graph k (Fin n) C} (S : Subgraph G) (x : Fin n) :
    (by classical exact ((choices F S).map S.augment).countP (fun T => decide (T.verts x)))=fiberWeight F S x := by
  classical
  rw [List.countP_map]
  unfold fiberWeight
  by_cases hx : S.verts x
  · rw [if_pos hx]
    apply List.countP_eq_length.mpr
    intro I _; exact decide_eq_true (Or.inl hx : (S.augment I).verts x)
  · rw [if_neg hx]
    unfold markedChoices
    apply List.countP_congr
    intro I _
    simp only [Function.comp_apply,decide_eq_true_eq]
    change S.verts x ∨ I x ↔ I x
    simp [hx]

theorem copyDegree_fiber_sum {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) (G : Graph k (Fin n) C) (x : Fin n) :
    copyDegree F G x=((allCopies F.core G).map (fun S => fiberWeight F S x)).sum := by
  classical
  rw [copyDegree_of_enumeration F G x _ (decoratedCopies_nodup F G) decoratedCopies_complete]
  unfold decoratedCopies
  rw [List.countP_flatMap]
  congr 1
  apply List.map_congr_left
  intro S _
  exact fiber_count F S x

-- Generic sum of two-valued weights, no assumptions about nonemptiness.
theorem weight_sum {α : Type} (L : List α) (p : α→Bool) (w : α→Nat) (A B : Nat)
    (h : ∀ s∈L, w s=if p s then A else B) :
    (L.map w).sum=L.countP p*A+(L.length-L.countP p)*B := by
  induction L with
  | nil => simp
  | cons s L ih =>
    have hs := h s (by simp)
    have ht := ih (fun t ht => h t (List.mem_cons_of_mem _ ht))
    have hle := List.countP_le_length (p:=p) (l:=L)
    rw [List.map_cons,List.sum_cons,hs,ht,List.countP_cons,List.length_cons]
    cases he : p s
    · simp [he]
      have hh : L.length+1-L.countP p=(L.length-L.countP p)+1 := by omega
      rw [hh,Nat.add_mul]
      omega
    · simp [he]
      rw [Nat.add_mul]
      omega

-- A graph-level affine law whenever the two fiber cardinalities are
-- specified. No assumption of the formula being true is made: the fiber
-- construction and count are derived from exact literal subgraphs.
theorem copyDegree_affine {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) (G : Graph k (Fin n) C) (x : Fin n) (A B : Nat)
    (hA : ∀ S, IsCopy F.core G S → (choices F S).length=A)
    (hB : ∀ S, IsCopy F.core G S → ¬S.verts x → markedChoices F S x=B) :
    copyDegree F G x=copyDegree F.core G x*A+((allCopies F.core G).length-copyDegree F.core G x)*B := by
  classical
  rw [copyDegree_fiber_sum]
  unfold copyDegree
  apply weight_sum
  intro S hs
  have hc := (mem_allCopies S).mp hs
  unfold fiberWeight
  by_cases hx : S.verts x
  · simp [hx,hA S hc]
  · simp [hx,hB S hc hx]

-- Equal core degrees remain equal after decorations if the two host
-- colors agree, OR neither color occurs on any isolated source vertex.
-- This is exactly the transfer needed for the two singleton-edge cases.
theorem equal_core_degree_transfer {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (x y : Fin n)
    (hcol : G.vertexColor x=G.vertexColor y ∨
      ((∀ u : IsolateVertex F, F.vertexColor u.val≠G.vertexColor x) ∧
       (∀ u : IsolateVertex F, F.vertexColor u.val≠G.vertexColor y)))
    (he : copyDegree F.core G x=copyDegree F.core G y) : copyDegree F G x=copyDegree F G y := by
  classical
  by_cases hcore : ∃ S : Subgraph G, IsCopy F.core G S
  · obtain ⟨S,⟨ws⟩⟩ := hcore
    let A := (choices F S).length
    have hA : ∀ T, IsCopy F.core G T → (choices F T).length=A := by
      intro T hT; obtain ⟨wt⟩ := hT; exact choices_length_constant wt ws
    have hb : ∃ B, (∀ T, IsCopy F.core G T → ¬T.verts x → markedChoices F T x=B) ∧
        (∀ T, IsCopy F.core G T → ¬T.verts y → markedChoices F T y=B) := by
      rcases hcol with hcol|⟨hx,hy⟩
      · by_cases hm : ∃ T : Subgraph G, IsCopy F.core G T ∧ ¬T.verts x
        · obtain ⟨T,⟨wt⟩,hT⟩ := hm
          refine ⟨markedChoices F T x,?_,?_⟩
          · intro R hR hRx; obtain ⟨wr⟩ := hR; exact marked_constant wr wt x x hRx hT rfl
          · intro R hR hRy; obtain ⟨wr⟩ := hR; exact marked_constant wr wt y x hRy hT hcol.symm
        · have hx : ∀ T, IsCopy F.core G T → T.verts x := by
            intro T hT; by_cases h : T.verts x
            · exact h
            · exact False.elim (hm ⟨T,hT,h⟩)
          have hdx : copyDegree F.core G x=(allCopies F.core G).length := by
            unfold copyDegree; apply List.countP_eq_length.mpr
            intro T hT; exact decide_eq_true (hx T ((mem_allCopies T).mp hT))
          have hdy : copyDegree F.core G y=(allCopies F.core G).length := he.symm.trans hdx
          unfold copyDegree at hdy
          have hy : ∀ T, IsCopy F.core G T → T.verts y := by
            intro T hT; exact of_decide_eq_true ((List.countP_eq_length.mp hdy) T ((mem_allCopies T).mpr hT))
          exact ⟨0,fun T hT hTx => False.elim (hTx (hx T hT)),fun T hT hTy => False.elim (hTy (hy T hT))⟩
      · exact ⟨0,fun T _ _ => marked_zero_if_no_isolates_of_color T x hx,fun T _ _ => marked_zero_if_no_isolates_of_color T y hy⟩
    obtain ⟨B,hBx,hBy⟩ := hb
    rw [copyDegree_affine F G x A B hA hBx,copyDegree_affine F G y A B hA hBy,he]
  · have hnil : allCopies F.core G=[] := by
      cases hl : allCopies F.core G with
      | nil => rfl
      | cons S L => exact False.elim (hcore ⟨S,(mem_allCopies S).mp (by rw [hl]; simp)⟩)
    rw [copyDegree_fiber_sum,copyDegree_fiber_sum,hnil]; rfl

#print axioms choices_transport_perm
#print axioms choices_length_constant
#print axioms marked_constant
#print axioms decoratedCopies_complete
#print axioms decoratedCopies_nodup
#print axioms copyDegree_affine
#print axioms equal_core_degree_transfer
end PaletteDecoration38
