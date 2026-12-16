import PaletteFinite38
import Lean

namespace PaletteObstructions38
open PaletteGraphModel38 PaletteFinite38

-- A finite-list map of distinct objects remains duplicate-free if the
-- map is injective on the original list.
theorem nodup_map_on {α β : Type} (f : α→β) (L : List α) (hd : L.Nodup)
    (hi : ∀ x∈L, ∀ y∈L, f x=f y → x=y) : (L.map f).Nodup := by
  induction L with
  | nil => simp
  | cons x L ih =>
    obtain ⟨hx,hL⟩ := List.nodup_cons.mp hd
    refine List.nodup_cons.mpr ⟨?_,ih hL ?_⟩
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      have hyx := hi y (List.mem_cons_of_mem _ hy) x (by simp) he
      exact hx (hyx ▸ hy)
    · intro y hy z hz h
      exact hi y (List.mem_cons_of_mem _ hy) z (List.mem_cons_of_mem _ hz) h

-- A bijection of the literal copy family swapping two membership
-- predicates proves their incidence counts equal.
theorem degree_equal_of_involution {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (x y : Fin n)
    (f : Subgraph G→Subgraph G)
    (hc : ∀ S, IsCopy F G S → IsCopy F G (f S))
    (hi : ∀ S, IsCopy F G S → f (f S)=S)
    (hs : ∀ S, IsCopy F G S → ((f S).verts x ↔ S.verts y)) :
    copyDegree F G x=copyDegree F G y := by
  classical
  let L := allCopies F G
  have hmap : (L.map f).Nodup := nodup_map_on f L (allCopies_nodup F G) (by
    intro S hS T hT he
    rw [← hi S ((mem_allCopies S).mp hS),← hi T ((mem_allCopies T).mp hT),he])
  have he : ∀ S, S∈L.map f ↔ S∈L := by
    intro S
    constructor
    · intro hm
      obtain ⟨T,hT,h⟩ := List.mem_map.mp hm
      rw [←h]
      exact (mem_allCopies _).mpr (hc T ((mem_allCopies T).mp hT))
    · intro hS
      have h := (mem_allCopies S).mp hS
      exact List.mem_map.mpr ⟨f S,(mem_allCopies _).mpr (hc S h),hi S h⟩
  have hp : (L.map f).Perm L := (List.perm_ext_iff_of_nodup hmap (allCopies_nodup F G)).mpr he
  unfold copyDegree
  change L.countP _ = L.countP _
  rw [← hp.countP_eq (fun S => decide (S.verts x)),List.countP_map]
  apply List.countP_congr
  intro S hS
  simp only [Function.comp_apply,decide_eq_true_eq]
  exact hs S ((mem_allCopies S).mp hS)

-- If no source vertex of color c is incident to an edge, no copy has a
-- selected incident edge at any host vertex of that color.
def OnlyIsolateColor {k : Kind} {U C : Type} (F : Graph k U C) (c : C) : Prop :=
  ∀ u, F.vertexColor u=c → ¬ F.incident u

theorem exclusive_onlyIsolateColor {k : Kind} {U C : Type} {F : Graph k U C}
    {u : IsolateVertex F} (h : Exclusive F u) : OnlyIsolateColor F (F.vertexColor u.val) := by
  intro v hv hi
  exact h ⟨v,hi⟩ hv.symm

theorem onlyIsolateColor_no_incident {k : Kind} {U V C : Type}
    {F : Graph k U C} {G : Graph k V C} {S : Subgraph G}
    (w : CopyWitness F G S) (x : V) (h : OnlyIsolateColor F (G.vertexColor x)) : ¬ S.incident x := by
  intro hi
  obtain ⟨u,hu⟩ := (w.image x).mp (incident_selected S hi)
  have hc := w.color u
  rw [hu] at hc
  exact h u hc.symm ((w.incident_iff u).mpr (hu ▸ hi))

-- Transpose two vertices, not necessarily an automorphism of the host.
noncomputable def swap {V : Type} (x y z : V) : V := by
  classical
  exact if z=x then y else if z=y then x else z

theorem swap_left {V : Type} (x y : V) : swap x y x=y := by
  classical
  simp [swap]

theorem swap_right {V : Type} (x y : V) : swap x y y=x := by
  classical
  by_cases h : x=y
  · subst y; simp [swap]
  · simp [swap,Ne.symm h]

theorem swap_involutive {V : Type} (x y z : V) : swap x y (swap x y z)=z := by
  classical
  by_cases hx : z=x
  · subst z; rw [swap_left,swap_right]
  · by_cases hy : z=y
    · subst z; rw [swap_right,swap_left]
    · simp [swap,hx,hy]

theorem swap_inj {V : Type} {x y u v : V} (h : swap x y u=swap x y v) : u=v := by
  simpa only [swap_involutive] using congrArg (swap x y) h

theorem swap_fixed {V : Type} {x y z : V} (hx : z≠x) (hy : z≠y) : swap x y z=z := by
  classical
  simp [swap,hx,hy]

theorem swap_color {V C : Type} (col : V→C) {x y : V} (h : col x=col y) (z : V) :
    col (swap x y z)=col z := by
  classical
  by_cases hx : z=x
  · subst z; rw [swap_left]; exact h.symm
  · by_cases hy : z=y
    · subst z; rw [swap_right]; exact h
    · rw [swap_fixed hx hy]

-- Only selected vertices move; selected edges remain fixed. In the case
-- used here the two transposed vertices have no selected incident edges.
noncomputable def swapSubgraph {k : Kind} {V C : Type} {G : Graph k V C}
    (x y : V) (S : Subgraph G) : Subgraph G := by
  classical
  exact if h : ¬ S.incident x ∧ ¬ S.incident y then
    {verts:=fun v => S.verts (swap x y v),edges:=S.edges,
     valid:=by
       intro u v he
       obtain ⟨hu,hv,hed⟩ := S.valid u v he
       have hux : u≠x := fun e => h.1 ⟨v,Or.inl (e ▸ he)⟩
       have huy : u≠y := fun e => h.2 ⟨v,Or.inl (e ▸ he)⟩
       have hvx : v≠x := fun e => h.1 ⟨u,Or.inr (e ▸ he)⟩
       have hvy : v≠y := fun e => h.2 ⟨u,Or.inr (e ▸ he)⟩
       rw [swap_fixed hux huy,swap_fixed hvx hvy]
       exact ⟨hu,hv,hed⟩,
     symmetric:=S.symmetric} else S

theorem swapSubgraph_edges {k : Kind} {V C : Type} {G : Graph k V C}
    (x y : V) (S : Subgraph G) (u v : V) : (swapSubgraph x y S).edges u v ↔ S.edges u v := by
  classical
  unfold swapSubgraph; split <;> rfl

theorem swapSubgraph_incident {k : Kind} {V C : Type} {G : Graph k V C}
    (x y : V) (S : Subgraph G) (v : V) : (swapSubgraph x y S).incident v ↔ S.incident v := by
  unfold Subgraph.incident
  simp only [swapSubgraph_edges]

theorem swapSubgraph_verts {k : Kind} {V C : Type} {G : Graph k V C}
    {x y : V} {S : Subgraph G} (h : ¬ S.incident x ∧ ¬ S.incident y) (v : V) :
    (swapSubgraph x y S).verts v ↔ S.verts (swap x y v) := by
  classical
  simp [swapSubgraph,h]

theorem swapSubgraph_involutive {k : Kind} {V C : Type} {G : Graph k V C}
    (x y : V) (S : Subgraph G) : swapSubgraph x y (swapSubgraph x y S)=S := by
  classical
  by_cases h : ¬S.incident x ∧ ¬S.incident y
  · have hh : ¬(swapSubgraph x y S).incident x ∧ ¬(swapSubgraph x y S).incident y := by
      simpa only [swapSubgraph_incident] using h
    apply subgraph_ext
    · intro v; rw [swapSubgraph_verts hh,swapSubgraph_verts h,swap_involutive]
    · intro u v; simp only [swapSubgraph_edges]
  · have he : swapSubgraph x y S=S := by simp [swapSubgraph,h]
    rw [he,he]

-- For any copy with no selected incident edge at the two positions, this
-- transposition preserves color-isomorphism even if host edges differ.
theorem swapSubgraph_isCopy {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F G S) {x y : V}
    (hcol : G.vertexColor x=G.vertexColor y) (hi : ¬ S.incident x ∧ ¬ S.incident y) :
    IsCopy F G (swapSubgraph x y S) := by
  refine ⟨{map:=fun u => swap x y (w.map u),inj:=?_,image:=?_,color:=?_,edge:=?_}⟩
  · intro u v h; exact w.inj u v (swap_inj h)
  · intro v
    rw [swapSubgraph_verts hi,w.image]
    constructor
    · rintro ⟨u,hu⟩
      exact ⟨u,by rw [hu,swap_involutive]⟩
    · rintro ⟨u,hu⟩
      exact ⟨u,by rw [←hu,swap_involutive]⟩
  · intro u; rw [swap_color _ hcol,w.color]
  · intro u v c
    rw [swapSubgraph_edges]
    constructor
    · intro h
      obtain ⟨he,hc⟩ := (w.edge u v c).mp h
      have hux : w.map u≠x := fun e => hi.1 ⟨w.map v,Or.inl (e ▸ he)⟩
      have huy : w.map u≠y := fun e => hi.2 ⟨w.map v,Or.inl (e ▸ he)⟩
      have hvx : w.map v≠x := fun e => hi.1 ⟨w.map u,Or.inr (e ▸ he)⟩
      have hvy : w.map v≠y := fun e => hi.2 ⟨w.map u,Or.inr (e ▸ he)⟩
      rw [swap_fixed hux huy,swap_fixed hvx hvy]
      exact ⟨he,hc⟩
    · rintro ⟨he,hc⟩
      have hux : swap x y (w.map u)≠x := fun e => hi.1 ⟨swap x y (w.map v),Or.inl ((congrArg (fun z => S.edges z (swap x y (w.map v))) e).mp he)⟩
      have huy : swap x y (w.map u)≠y := fun e => hi.2 ⟨swap x y (w.map v),Or.inl ((congrArg (fun z => S.edges z (swap x y (w.map v))) e).mp he)⟩
      have hvx : swap x y (w.map v)≠x := fun e => hi.1 ⟨swap x y (w.map u),Or.inr ((congrArg (fun z => S.edges (swap x y (w.map u)) z) e).mp he)⟩
      have hvy : swap x y (w.map v)≠y := fun e => hi.2 ⟨swap x y (w.map u),Or.inr ((congrArg (fun z => S.edges (swap x y (w.map u)) z) e).mp he)⟩
      have hu : swap x y (w.map u)=w.map u := by
        have hh := swap_fixed hux huy
        rw [swap_involutive] at hh
        exact hh.symm
      have hv : swap x y (w.map v)=w.map v := by
        have hh := swap_fixed hvx hvy
        rw [swap_involutive] at hh
        exact hh.symm
      rw [hu,hv] at he hc
      exact (w.edge u v c).mpr ⟨he,hc⟩

-- All host vertices of a color exclusive to source isolates have exactly
-- the same literal F-degree. This holds for arbitrary extra host edges.
theorem onlyIsolateColor_degree_equal {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (x y : Fin n)
    (hcol : G.vertexColor x=G.vertexColor y) (hc : OnlyIsolateColor F (G.vertexColor x)) :
    copyDegree F G x=copyDegree F G y := by
  have h : ∀ S, IsCopy F G S → ¬S.incident x ∧ ¬S.incident y := by
    intro S hS
    obtain ⟨w⟩ := hS
    exact ⟨onlyIsolateColor_no_incident w x hc,onlyIsolateColor_no_incident w y (hcol ▸ hc)⟩
  apply degree_equal_of_involution x y (swapSubgraph x y)
  · intro S hS
    obtain ⟨w⟩ := hS
    exact swapSubgraph_isCopy w hcol (h S ⟨w⟩)
  · intro S _; exact swapSubgraph_involutive x y S
  · intro S hS; rw [swapSubgraph_verts (h S hS),swap_left]

-- A color absent altogether from the source has degree zero.
theorem absent_color_degree_zero {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (x : Fin n)
    (h : ∀ u, F.vertexColor u≠G.vertexColor x) : copyDegree F G x=0 := by
  classical
  unfold copyDegree
  apply List.countP_eq_zero.mpr
  intro S hS hs
  have hx : S.verts x := of_decide_eq_true hs
  obtain ⟨w⟩ := (mem_allCopies S).mp hS
  obtain ⟨u,hu⟩ := (w.image x).mp hx
  have hc := w.color u
  rw [hu] at hc
  exact h u hc.symm

-- An irregular host of order at least 2 contains a copy.
theorem irregular_has_copy {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (hn : 2≤n) (h : Irregular F G) :
    ∃ S : Subgraph G, IsCopy F G S := by
  classical
  by_cases he : ∃ S : Subgraph G, IsCopy F G S
  · exact he
  · have hnil : allCopies F G=[] := by
      cases hl : allCopies F G with
      | nil => rfl
      | cons S L => exact False.elim (he ⟨S,(mem_allCopies S).mp (by rw [hl]; simp)⟩)
    let x : Fin n := ⟨0,by omega⟩
    let y : Fin n := ⟨1,by omega⟩
    have heq : copyDegree F G x=copyDegree F G y := by unfold copyDegree; rw [hnil]; rfl
    have hh := congrArg Fin.val (h x y heq)
    change (0:Nat)=1 at hh
    omega

-- Obstruction 2, at the exact graph-copy level: with at least two
-- distinct exclusive source isolates, no irregular host can have >=2
-- vertices. Both same-color and different-color cases are included.
theorem irregular_exclusive_unique {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (hn : 2≤n) (hir : Irregular F G)
    (u v : IsolateVertex F) (hu : Exclusive F u) (hv : Exclusive F v) : u=v := by
  classical
  obtain ⟨S,⟨w⟩⟩ := irregular_has_copy hn hir
  let x := w.map u.val
  let y := w.map v.val
  have hc : OnlyIsolateColor F (G.vertexColor x) := by
    rw [show G.vertexColor x=F.vertexColor u.val from w.color u.val]
    exact exclusive_onlyIsolateColor hu
  have hd : OnlyIsolateColor F (G.vertexColor y) := by
    rw [show G.vertexColor y=F.vertexColor v.val from w.color v.val]
    exact exclusive_onlyIsolateColor hv
  have hxu : ∀ z, G.vertexColor z=G.vertexColor x → z=x := by
    intro z hz
    exact (hir x z (onlyIsolateColor_degree_equal x z hz.symm hc)).symm
  have hyv : ∀ z, G.vertexColor z=G.vertexColor y → z=y := by
    intro z hz
    exact (hir y z (onlyIsolateColor_degree_equal y z hz.symm hd)).symm
  have hmem : ∀ T, IsCopy F G T → T.verts x ∧ T.verts y := by
    intro T hT
    obtain ⟨q⟩ := hT
    have hx : q.map u.val=x := hxu _ ((q.color u.val).trans (w.color u.val).symm)
    have hy : q.map v.val=y := hyv _ ((q.color v.val).trans (w.color v.val).symm)
    exact ⟨(q.image x).mpr ⟨u.val,hx⟩,(q.image y).mpr ⟨v.val,hy⟩⟩
  have heq : copyDegree F G x=copyDegree F G y := by
    unfold copyDegree
    apply List.countP_congr
    intro T hT
    obtain ⟨hx,hy⟩ := hmem T ((mem_allCopies T).mp hT)
    simp [hx,hy]
  exact Subtype.ext (w.inj u.val v.val (hir x y heq))

-- Obstruction 1: a graph with no source edges has at most one host vertex
-- per source vertex color, plus possibly one vertex of an unused color.
theorem edgeless_irregular_bound {k : Kind} {m n : Nat} {C : Type}
    {F : Graph k (Fin m) C} {G : Graph k (Fin n) C} (he : ∀ u, ¬F.incident u)
    (hir : Irregular F G) : n≤m+1 := by
  classical
  let repr : Fin n→Option (Fin m) := fun x =>
    if h : ∃ u, F.vertexColor u=G.vertexColor x then some (Classical.choose h) else none
  have hrepr : ∀ x u, repr x=some u → F.vertexColor u=G.vertexColor x := by
    intro x u h
    unfold repr at h
    split at h
    · rename_i h' 
      have e : Classical.choose h'=u := Option.some.inj h
      exact e ▸ Classical.choose_spec h'
    · simp at h
  have hnone : ∀ x, repr x=none → ∀ u, F.vertexColor u≠G.vertexColor x := by
    intro x h u hu
    unfold repr at h
    split at h
    · simp at h
    · rename_i h'; exact h' ⟨u,hu⟩
  have hinj : ∀ x y, repr x=repr y → x=y := by
    intro x y h
    apply hir x y
    cases hx : repr x with
    | none =>
      have hy : repr y=none := h.symm.trans hx
      rw [absent_color_degree_zero x (hnone x hx),absent_color_degree_zero y (hnone y hy)]
    | some u =>
      have hy : repr y=some u := h.symm.trans hx
      exact onlyIsolateColor_degree_equal x y ((hrepr x u hx).symm.trans (hrepr y u hy)) (by intro v _; exact he v)
  let L := (List.finRange n).map repr
  let K := none :: (List.finRange m).map some
  have hL : L.Nodup := nodup_map_on _ _ (List.nodup_finRange _) (by intro x _ y _ h; exact hinj x y h)
  have hsub : L⊆K := by
    intro q _
    cases q with
    | none => simp [K]
    | some u => exact List.mem_cons_of_mem _ (List.mem_map.mpr ⟨u,List.mem_finRange u,rfl⟩)
  have hlen := hL.length_le_of_subset hsub
  simpa [L,K] using hlen

theorem unbounded_core_nonempty {k : Kind} {m : Nat} {C : Type} {F : Graph k (Fin m) C}
    (h : UnboundedIrregular F) : Nonempty (CoreVertex F) := by
  classical
  by_cases he : Nonempty (CoreVertex F)
  · exact he
  · obtain ⟨n,hn,G,hG⟩ := h (m+1)
    have hh : ∀ u, ¬F.incident u := fun u hu => he ⟨⟨u,hu⟩⟩
    have hbound := edgeless_irregular_bound hh hG
    omega

theorem unbounded_exclusive_unique {k : Kind} {U C : Type} {F : Graph k U C}
    (h : UnboundedIrregular F) (u v : IsolateVertex F) (hu : Exclusive F u) (hv : Exclusive F v) : u=v := by
  obtain ⟨n,hn,G,hG⟩ := h 1
  exact irregular_exclusive_unique (by omega) hG u v hu hv

#print axioms degree_equal_of_involution
#print axioms swapSubgraph_isCopy
#print axioms onlyIsolateColor_degree_equal
#print axioms irregular_has_copy
#print axioms irregular_exclusive_unique
#print axioms edgeless_irregular_bound
#print axioms unbounded_core_nonempty
#print axioms unbounded_exclusive_unique
end PaletteObstructions38
