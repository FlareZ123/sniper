import PaletteDecoration38
import Lean

namespace PaletteEdge38
open PaletteGraphModel38 PaletteFinite38 PaletteObstructions38 PaletteDegreeCollision38 PaletteCut38 PaletteDecoration38

-- The literal edge subgraph on two vertices contains exactly the host
-- edge between them (both representations in the undirected case).
def edgeSubgraph {k : Kind} {V C : Type} (G : Graph k V C) (x y : V) : Subgraph G where
  verts v := v=x ∨ v=y
  edges u v := ((u=x ∧ v=y) ∨ (u=y ∧ v=x)) ∧ G.edgeColor u v≠none
  valid u v h := by
    obtain ⟨h,he⟩ := h
    rcases h with ⟨h1,h2⟩|⟨h1,h2⟩
    · exact ⟨Or.inl h1,Or.inr h2,he⟩
    · exact ⟨Or.inr h1,Or.inl h2,he⟩
  symmetric hk u v := by
    constructor <;> rintro ⟨h,he⟩
    · refine ⟨?_,?_⟩
      · rcases h with ⟨a,b⟩|⟨a,b⟩
        · exact Or.inr ⟨b,a⟩
        · exact Or.inl ⟨b,a⟩
      · rw [G.symmetric hk v u]; exact he
    · refine ⟨?_,?_⟩
      · rcases h with ⟨a,b⟩|⟨a,b⟩
        · exact Or.inr ⟨b,a⟩
        · exact Or.inl ⟨b,a⟩
      · rw [G.symmetric hk u v]; exact he

theorem edgeSubgraph_comm {k : Kind} {V C : Type} (G : Graph k V C) (x y : V) :
    edgeSubgraph G x y=edgeSubgraph G y x := by
  apply subgraph_ext
  · intro v; exact or_comm
  · intro u v
    change (((u=x ∧ v=y) ∨ (u=y ∧ v=x)) ∧ _) ↔ (((u=y ∧ v=x) ∨ (u=x ∧ v=y)) ∧ _)
    exact ⟨fun h => ⟨h.1.elim Or.inr Or.inl,h.2⟩,fun h => ⟨h.1.elim Or.inr Or.inl,h.2⟩⟩

-- If the forward source and host edges match, so do their reverse
-- representations: equality in an undirected graph, absence in an orientation.
theorem reverse_label {k : Kind} {U V C : Type} {K : Graph k U C} {G : Graph k V C}
    {a b : U} {x y : V} {l : C} (ha : K.edgeColor a b=some l) (hx : G.edgeColor x y=some l) :
    K.edgeColor b a=G.edgeColor y x := by
  cases k with
  | undirected => rw [K.symmetric rfl b a,G.symmetric rfl y x,ha,hx]
  | oriented => rw [K.antiparallel rfl a b (by rw [ha]; simp),G.antiparallel rfl x y (by rw [hx]; simp)]

-- Symmetric eligible relation, including directed endpoint roles and
-- edge labels. One literal edge, not two oriented embeddings, is counted.
def Eligible {k : Kind} {U V C : Type} (K : Graph k U C) (G : Graph k V C) (a b : U) (l : C)
    (x y : V) : Prop :=
  (G.vertexColor x=K.vertexColor a ∧ G.vertexColor y=K.vertexColor b ∧ G.edgeColor x y=some l) ∨
  (G.vertexColor y=K.vertexColor a ∧ G.vertexColor x=K.vertexColor b ∧ G.edgeColor y x=some l)

theorem eligible_symm {k : Kind} {U V C : Type} (K : Graph k U C) (G : Graph k V C) (a b : U) (l : C) (x y : V) :
    Eligible K G a b l x y ↔ Eligible K G a b l y x := or_comm

theorem eligible_irrefl {k : Kind} {U V C : Type} (K : Graph k U C) (G : Graph k V C) (a b : U) (l : C) (x : V) :
    ¬ Eligible K G a b l x x := by
  intro h; rcases h with ⟨_,_,he⟩|⟨_,_,he⟩ <;> rw [G.loopless] at he <;> contradiction

theorem eligible_ne {k : Kind} {U V C : Type} {K : Graph k U C} {G : Graph k V C} {a b : U} {l : C} {x y : V}
    (h : Eligible K G a b l x y) : x≠y := by intro e; subst y; exact eligible_irrefl K G a b l x h

-- A two-vertex source with one edge or arc has exactly one literal copy
-- on every eligible pair, independent of how many isomorphisms witness it.
theorem edgeCopy_forward {k : Kind} {U V C : Type} {K : Graph k U C} {G : Graph k V C}
    (a b : U) (hab : a≠b) (hU : ∀ u, u=a ∨ u=b) (l : C) (hl : K.edgeColor a b=some l)
    (x y : V) (hx : G.vertexColor x=K.vertexColor a) (hy : G.vertexColor y=K.vertexColor b)
    (he : G.edgeColor x y=some l) : IsCopy K G (edgeSubgraph G x y) := by
  classical
  have hxy : x≠y := eligible_ne (K:=K) (a:=a) (b:=b) (Or.inl ⟨hx,hy,he⟩)
  let f : U→V := fun u => if u=a then x else y
  have fa : f a=x := by simp [f]
  have fb : f b=y := by simp [f,Ne.symm hab]
  have hrev := reverse_label hl he
  refine ⟨{map:=f,inj:=?_,image:=?_,color:=?_,edge:=?_}⟩
  · intro u v h
    rcases hU u with rfl|rfl <;> rcases hU v with rfl|rfl <;> simp_all
  · intro v
    change v=x ∨ v=y ↔ ∃ u, f u=v
    constructor
    · rintro (rfl|rfl)
      · exact ⟨a,fa⟩
      · exact ⟨b,fb⟩
    · rintro ⟨u,hu⟩
      rcases hU u with rfl|rfl
      · exact Or.inl (hu.symm.trans fa)
      · exact Or.inr (hu.symm.trans fb)
  · intro u; rcases hU u with rfl|rfl
    · rw [fa]; exact hx
    · rw [fb]; exact hy
  · intro u v c
    change K.edgeColor u v=some c ↔
      (((f u=x ∧ f v=y) ∨ (f u=y ∧ f v=x)) ∧ G.edgeColor (f u) (f v)≠none) ∧ G.edgeColor (f u) (f v)=some c
    rcases hU u with rfl|rfl <;> rcases hU v with rfl|rfl
    · simp [fa,K.loopless,G.loopless]
    · rw [fa,fb,hl,he]; simp
    · rw [fb,fa,hrev]
      constructor
      · intro h; exact ⟨⟨Or.inr ⟨rfl,rfl⟩,by rw [h]; simp⟩,h⟩
      · exact And.right
    · simp [fb,K.loopless,G.loopless]

theorem eligible_copy {k : Kind} {U V C : Type} {K : Graph k U C} {G : Graph k V C}
    (a b : U) (hab : a≠b) (hU : ∀ u, u=a ∨ u=b) (l : C) (hl : K.edgeColor a b=some l)
    (x y : V) (h : Eligible K G a b l x y) : IsCopy K G (edgeSubgraph G x y) := by
  rcases h with ⟨hx,hy,he⟩|⟨hy,hx,he⟩
  · exact edgeCopy_forward a b hab hU l hl x y hx hy he
  · rw [edgeSubgraph_comm]; exact edgeCopy_forward a b hab hU l hl y x hy hx he

-- Every literal copy of the two-vertex source is exactly the eligible
-- edge determined by the two image vertices, with no possible extra edge.
theorem edgeCopy_shape {k : Kind} {U V C : Type} {K : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness K G S) (a b : U) (hab : a≠b)
    (hU : ∀ u, u=a ∨ u=b) (l : C) (hl : K.edgeColor a b=some l) :
    S=edgeSubgraph G (w.map a) (w.map b) ∧ Eligible K G a b l (w.map a) (w.map b) := by
  have hxy : w.map a≠w.map b := fun he => hab (w.inj _ _ he)
  obtain ⟨hfwd,hcol⟩ := (w.edge a b l).mp hl
  have hrev := reverse_label hl hcol
  have hv : ∀ z, S.verts z ↔ z=w.map a ∨ z=w.map b := by
    intro z; constructor
    · intro hz; obtain ⟨u,hu⟩ := (w.image z).mp hz
      rcases hU u with rfl|rfl
      · exact Or.inl hu.symm
      · exact Or.inr hu.symm
    · rintro (rfl|rfl)
      · exact (w.image _).mpr ⟨a,rfl⟩
      · exact (w.image _).mpr ⟨b,rfl⟩
  refine ⟨?_,Or.inl ⟨w.color a,w.color b,hcol⟩⟩
  apply subgraph_ext
  · exact hv
  · intro u v
    change S.edges u v ↔ ((u=w.map a ∧ v=w.map b) ∨ (u=w.map b ∧ v=w.map a)) ∧ G.edgeColor u v≠none
    constructor
    · intro he
      obtain ⟨hu,hv',hn⟩ := S.valid u v he
      refine ⟨?_,hn⟩
      rcases (hv u).mp hu with h1|h1 <;> rcases (hv v).mp hv' with h2|h2
      · exact False.elim (hn (by rw [h1,h2,G.loopless]))
      · exact Or.inl ⟨h1,h2⟩
      · exact Or.inr ⟨h1,h2⟩
      · exact False.elim (hn (by rw [h1,h2,G.loopless]))
    · rintro ⟨h,hn⟩
      rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact hfwd
      · obtain ⟨c,hc⟩ := some_of_ne_none _ hn
        exact ((w.edge b a c).mp (hrev.trans hc)).1

-- Exact degree of a two-vertex source: the number of eligible neighbors
-- in the host palette, counting each literal subgraph exactly once.
theorem edge_copy_degree {k : Kind} {U C : Type} {n : Nat}
    (K : Graph k U C) (G : Graph k (Fin n) C) (a b : U) (hab : a≠b)
    (hU : ∀ u, u=a ∨ u=b) (l : C) (hl : K.edgeColor a b=some l) (x : Fin n)
    (L : List (Fin n)) (hd : L.Nodup)
    (hL : ∀ v, v∈L ↔ G.vertexColor v=K.vertexColor a ∨ G.vertexColor v=K.vertexColor b) :
    copyDegree K G x=degree L (Eligible K G a b l) x := by
  classical
  let N := L.filter (fun y => decide (Eligible K G a b l x y))
  have hN : ∀ y, y∈N ↔ Eligible K G a b l x y := by
    intro y; simp only [N,List.mem_filter,decide_eq_true_eq,hL]
    constructor
    · exact And.right
    · intro h; refine ⟨?_,h⟩; rcases h with ⟨_,hy,_⟩|⟨hy,_,_⟩
      · exact Or.inr hy
      · exact Or.inl hy
  let E := N.map (edgeSubgraph G x)
  have he : E.Nodup := nodup_map_on _ _ (List.filter_sublist.nodup hd) (by
    intro y hy z hz h
    have hv : (edgeSubgraph G x y).verts y := Or.inr rfl
    rw [h] at hv
    change y=x ∨ y=z at hv
    exact hv.elim (fun h => False.elim ((eligible_ne ((hN y).mp hy)) h.symm)) id)
  let D := (allCopies K G).filter (fun S => decide (S.verts x))
  have hD : D.Nodup := List.filter_sublist.nodup (allCopies_nodup K G)
  have hmem : ∀ S, S∈E ↔ S∈D := by
    intro S
    have hD' : S∈D ↔ IsCopy K G S ∧ S.verts x := by simp [D,mem_allCopies]
    rw [hD']
    constructor
    · intro h; obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
      exact ⟨eligible_copy a b hab hU l hl x y ((hN y).mp hy),Or.inl rfl⟩
    · rintro ⟨⟨w⟩,hx⟩
      obtain ⟨hs,he⟩ := edgeCopy_shape w a b hab hU l hl
      rw [hs] at hx
      change x=w.map a ∨ x=w.map b at hx
      rcases hx with hx|hx
      · exact List.mem_map.mpr ⟨w.map b,(hN _).mpr (hx ▸ he),(congrArg (fun z => edgeSubgraph G z (w.map b)) hx).trans hs.symm⟩
      · refine List.mem_map.mpr ⟨w.map a,(hN _).mpr (hx ▸ (eligible_symm K G a b l _ _).mp he),?_⟩
        exact (congrArg (fun z => edgeSubgraph G z (w.map a)) hx).trans ((edgeSubgraph_comm G _ _).trans hs.symm)
  have hp := ((List.perm_ext_iff_of_nodup he hD).mpr hmem).length_eq
  unfold copyDegree degree
  simp only [List.countP_eq_length_filter]
  simpa [E,N,D] using hp.symm

-- Palette-cluster endpoint restriction, stated using actual source core
-- vertices. No other incident vertex can have either endpoint color.
def endpointPalette {k : Kind} {U C : Type} {F : Graph k U C} (u v : CoreVertex F) (c : C) : Prop :=
  c=F.vertexColor u.val ∨ c=F.vertexColor v.val

theorem endpoint_in_cluster {k : Kind} {U C : Type} {F : Graph k U C} {u v w : CoreVertex F}
    (h : SingleEdgeCluster F u v) (hc : endpointPalette u v (F.vertexColor w.val)) : w=u ∨ w=v := by
  apply (h.2.2 w).mp
  rcases hc with h1|h1
  · exact .color h1.symm
  · exact .trans (.adj h.2.1) (.color h1.symm)

theorem singleEdgeCluster_symm {k : Kind} {U C : Type} {F : Graph k U C} {u v : CoreVertex F}
    (h : SingleEdgeCluster F u v) : SingleEdgeCluster F v u := by
  refine ⟨Ne.symm h.1,h.2.1.elim Or.inr Or.inl,?_⟩
  intro w
  constructor
  · intro hw
    exact ((h.2.2 w).mp (.trans (.adj h.2.1) hw)).elim Or.inr Or.inl
  · rintro (rfl|rfl)
    · exact .refl _
    · exact .adj (h.2.1.elim Or.inr Or.inl)

theorem cluster_colorCut {k : Kind} {U C : Type} {F : Graph k U C} {u v : CoreVertex F}
    (h : SingleEdgeCluster F u v) : ColorCut F (endpointPalette u v) := by
  intro a b hab
  let x : CoreVertex F := ⟨a,⟨b,Or.inl hab⟩⟩
  let y : CoreVertex F := ⟨b,⟨a,Or.inr hab⟩⟩
  have hx : PaletteReach F x y := .adj (Or.inl hab)
  have hu : ∀ z : CoreVertex F, endpointPalette u v (F.vertexColor z.val) → PaletteReach F u z := by
    intro z hz; exact (h.2.2 z).mpr (endpoint_in_cluster h hz)
  have hp : ∀ z : CoreVertex F, PaletteReach F u z → endpointPalette u v (F.vertexColor z.val) := by
    intro z hz; rcases (h.2.2 z).mp hz with rfl|rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
  exact ⟨fun ha => hp y (.trans (hu x ha) hx),fun hb => hp x (.trans (hu y hb) (paletteReach_symm hx))⟩

-- An isolated vertex of the source color part is isolated in the whole
-- source, because the color cut excludes all crossing source edges.
theorem local_isolate_global {k : Kind} {U C : Type} {F : Graph k U C} {P : C→Prop}
    (hcut : ColorCut F P) (x : IsolateVertex (colorPart F P)) : ¬F.incident x.val.val := by
  rintro ⟨y,hy⟩
  rcases hy with he|he
  · have hp := (hcut x.val.val y he).mp x.val.property
    exact x.property ⟨⟨y,hp⟩,Or.inl he⟩
  · have hp := (hcut y x.val.val he).mpr x.val.property
    exact x.property ⟨⟨y,hp⟩,Or.inr he⟩

-- The remaining obstruction, forward endpoint ordering. Handles both
-- monochromatic edge clusters with arbitrary local isolates and
-- bichromatic edge clusters with no endpoint-color isolates.
theorem bad_cluster_forward {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (hn : 2≤n) (hir : Irregular F G)
    {u v : CoreVertex F} (h : SingleEdgeCluster F u v) (hf : F.edgeColor u.val v.val≠none)
    (hbad : F.vertexColor u.val=F.vertexColor v.val ∨
      ∀ z : IsolateVertex F, ¬endpointPalette u v (F.vertexColor z.val)) : False := by
  classical
  let P := endpointPalette u v
  let A := colorPart F P
  let K := A.core
  let a0 : ColorVertex F P := ⟨u.val,Or.inl rfl⟩
  let b0 : ColorVertex F P := ⟨v.val,Or.inr rfl⟩
  let a : CoreVertex A := ⟨a0,⟨b0,Or.inl hf⟩⟩
  let b : CoreVertex A := ⟨b0,⟨a0,Or.inr hf⟩⟩
  have hab : a≠b := by
    intro he
    exact h.1 (Subtype.ext (congrArg (fun z : CoreVertex A => z.val.val) he))
  have hU : ∀ z : CoreVertex A, z=a ∨ z=b := by
    intro z
    have hz : F.incident z.val.val := by
      obtain ⟨w,hw⟩ := z.property
      exact ⟨w.val,hw⟩
    let t : CoreVertex F := ⟨z.val.val,hz⟩
    have he := endpoint_in_cluster h (w:=t) z.val.property
    rcases he with he|he
    · exact Or.inl (Subtype.ext (Subtype.ext ((congrArg (fun q : CoreVertex F => q.val) he))))
    · exact Or.inr (Subtype.ext (Subtype.ext ((congrArg (fun q : CoreVertex F => q.val) he))))
  obtain ⟨l,hl⟩ := some_of_ne_none _ hf
  have hlabel : K.edgeColor a b=some l := hl
  have hcut : ColorCut F P := cluster_colorCut h
  let L := (List.finRange n).filter (fun x => decide (P (G.vertexColor x)))
  have hL : ∀ x, x∈L ↔ P (G.vertexColor x) := by intro x; simp [L,List.mem_finRange]
  have hnd : L.Nodup := List.filter_sublist.nodup (List.nodup_finRange n)
  obtain ⟨S,⟨w⟩⟩ := irregular_has_copy hn hir
  have htwo : 2≤L.length := by
    let x := w.map u.val
    let y := w.map v.val
    have hx : x∈L := (hL _).mpr (Or.inl (w.color u.val))
    have hy : y∈L := (hL _).mpr (Or.inr (w.color v.val))
    have hne : x≠y := fun e => h.1 (Subtype.ext (w.inj _ _ e))
    have hd : [x,y].Nodup := by simp [hne]
    have hsub : [x,y]⊆L := by
      intro z hz; simp only [List.mem_cons,List.mem_nil_iff,or_false] at hz
      exact hz.elim (fun e => e.symm ▸ hx) (fun e => e.symm ▸ hy)
    exact hd.length_le_of_subset hsub
  let E := Eligible K G a b l
  obtain ⟨x,hx,y,hy,hxy,he⟩ := repeated_degree L E hnd htwo
    (fun z _ => eligible_irrefl K G a b l z) (fun z _ t _ => eligible_symm K G a b l z t)
  have hDx := edge_copy_degree K G a b hab hU l hlabel x L hnd hL
  have hDy := edge_copy_degree K G a b hab hU l hlabel y L hnd hL
  have hD : copyDegree K G x=copyDegree K G y := hDx.trans (he.trans hDy.symm)
  have hc : G.vertexColor x=G.vertexColor y ∨
    ((∀ z : IsolateVertex A, A.vertexColor z.val≠G.vertexColor x) ∧
      ∀ z : IsolateVertex A, A.vertexColor z.val≠G.vertexColor y) := by
    rcases hbad with hmono|hiso
    · have h1 := (hL x).mp hx
      have h2 := (hL y).mp hy
      change G.vertexColor x=F.vertexColor u.val ∨ G.vertexColor x=F.vertexColor v.val at h1
      change G.vertexColor y=F.vertexColor u.val ∨ G.vertexColor y=F.vertexColor v.val at h2
      rw [←hmono] at h1 h2
      exact Or.inl ((h1.elim id id).trans (h2.elim id id).symm)
    · have hh : ∀ z : IsolateVertex A, False := fun z =>
        hiso ⟨z.val.val,local_isolate_global hcut z⟩ z.val.property
      exact Or.inr ⟨fun z _ => hh z,fun z _ => hh z⟩
  have hd := equal_core_degree_transfer (F:=A) (G:=G) x y hc hD
  have hfullx := copyDegree_cut_left (F:=F) (G:=G) (P:=P) hcut x ((hL _).mp hx)
  have hfully := copyDegree_cut_left (F:=F) (G:=G) (P:=P) hcut y ((hL _).mp hy)
  apply hxy
  apply hir x y
  rw [hfullx,hfully,hd]

theorem bad_cluster {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} (hn : 2≤n) (hir : Irregular F G)
    {u v : CoreVertex F} (h : SingleEdgeCluster F u v)
    (hbad : F.vertexColor u.val=F.vertexColor v.val ∨
      ∀ z : IsolateVertex F, ¬endpointPalette u v (F.vertexColor z.val)) : False := by
  rcases h.2.1 with h1|h1
  · exact bad_cluster_forward hn hir h h1 hbad
  · have hbad' : F.vertexColor v.val=F.vertexColor u.val ∨
      ∀ z : IsolateVertex F, ¬endpointPalette v u (F.vertexColor z.val) := by
      rcases hbad with hcol|hiso
      · exact Or.inl hcol.symm
      · exact Or.inr (fun z hz => hiso z (hz.elim Or.inr Or.inl))
    exact bad_cluster_forward hn hir (singleEdgeCluster_symm h) h1 hbad'

-- The entire necessary direction of the analytic classification is now
-- a theorem about the original literal graph-copy degree, including
-- unrestricted palettes, arbitrary extra host edges and zero degrees.
theorem unbounded_necessity {k : Kind} {m : Nat} {C : Type} {F : Graph k (Fin m) C}
    (h : UnboundedIrregular F) : GoodPattern F := by
  classical
  refine ⟨unbounded_core_nonempty h,unbounded_exclusive_unique h,?_,?_⟩
  · intro u v hc he
    obtain ⟨n,hn,G,hG⟩ := h 1
    exact bad_cluster (by omega) hG hc (Or.inl he)
  · intro u v hc
    by_cases he : ∃ z : IsolateVertex F, F.vertexColor z.val=F.vertexColor u.val ∨ F.vertexColor z.val=F.vertexColor v.val
    · exact he
    · obtain ⟨n,hn,G,hG⟩ := h 1
      exact False.elim (bad_cluster (by omega) hG hc (Or.inr (fun z hz => he ⟨z,hz⟩)))

#print axioms edgeCopy_forward
#print axioms edgeCopy_shape
#print axioms edge_copy_degree
#print axioms cluster_colorCut
#print axioms bad_cluster
#print axioms unbounded_necessity
end PaletteEdge38
