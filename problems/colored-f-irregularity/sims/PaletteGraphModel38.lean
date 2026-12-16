import Lean

namespace PaletteGraphModel38

inductive Kind where
  | undirected
  | oriented

-- A single common palette C for vertices and edges; arbitrary total coloring.
-- An undirected edge is represented symmetrically; an oriented edge has no
-- reverse arc. The Option is none precisely for a nonedge.
structure Graph (k : Kind) (V C : Type) where
  vertexColor : V → C
  edgeColor : V → V → Option C
  loopless : ∀ v, edgeColor v v = none
  symmetric : k = .undirected → ∀ u v, edgeColor u v = edgeColor v u
  antiparallel : k = .oriented → ∀ u v, edgeColor u v ≠ none → edgeColor v u = none

-- Actual subgraphs have their own selected edges, not all host edges on
-- the selected vertices. Undirected selected edges are symmetric.
structure Subgraph {k : Kind} {V C : Type} (G : Graph k V C) where
  verts : V → Prop
  edges : V → V → Prop
  valid : ∀ u v, edges u v → verts u ∧ verts v ∧ G.edgeColor u v ≠ none
  symmetric : k = .undirected → ∀ u v, edges u v ↔ edges v u

theorem subgraph_ext {k : Kind} {V C : Type} {G : Graph k V C}
    (S T : Subgraph G) (hv : ∀ v, S.verts v ↔ T.verts v)
    (he : ∀ u v, S.edges u v ↔ T.edges u v) : S=T := by
  cases S with
  | mk vs es hs ss =>
    cases T with
    | mk vt et ht st =>
      have h1 : vs=vt := funext (fun v => propext (hv v))
      have h2 : es=et := funext (fun u => funext (fun v => propext (he u v)))
      subst vt; subst et; rfl

-- Source and selected-subgraph incidence (either direction).
def Graph.incident {k : Kind} {V C : Type} (F : Graph k V C) (v : V) : Prop :=
  ∃ w, F.edgeColor v w ≠ none ∨ F.edgeColor w v ≠ none

def Subgraph.incident {k : Kind} {V C : Type} {G : Graph k V C}
    (S : Subgraph G) (v : V) : Prop := ∃ w, S.edges v w ∨ S.edges w v

def Subgraph.isolated {k : Kind} {V C : Type} {G : Graph k V C}
    (S : Subgraph G) (v : V) : Prop := S.verts v ∧ ¬ S.incident v

theorem incident_selected {k : Kind} {V C : Type} {G : Graph k V C}
    (S : Subgraph G) {v : V} (h : S.incident v) : S.verts v := by
  obtain ⟨w,hw⟩ := h
  cases hw with
  | inl he => exact (S.valid v w he).1
  | inr he => exact (S.valid w v he).2.1

abbrev CoreVertex {k : Kind} {V C : Type} (F : Graph k V C) := {v : V // F.incident v}
abbrev IsolateVertex {k : Kind} {V C : Type} (F : Graph k V C) := {v : V // ¬ F.incident v}

def Graph.core {k : Kind} {V C : Type} (F : Graph k V C) : Graph k (CoreVertex F) C where
  vertexColor v := F.vertexColor v.val
  edgeColor u v := F.edgeColor u.val v.val
  loopless v := F.loopless v.val
  symmetric hk u v := F.symmetric hk u.val v.val
  antiparallel hk u v := F.antiparallel hk u.val v.val

theorem core_all_incident {k : Kind} {V C : Type} (F : Graph k V C) (v : CoreVertex F) : F.core.incident v := by
  obtain ⟨w,hw⟩ := v.property
  have hw' : F.incident w := by
    refine ⟨v.val,?_⟩
    exact hw.elim Or.inr Or.inl
  exact ⟨⟨w,hw'⟩,hw⟩

def Subgraph.core {k : Kind} {V C : Type} {G : Graph k V C}
    (S : Subgraph G) : Subgraph G where
  verts := S.incident
  edges := S.edges
  valid u v h := ⟨⟨v,Or.inl h⟩,⟨u,Or.inr h⟩,(S.valid u v h).2.2⟩
  symmetric := S.symmetric

-- A witness is a color-preserving isomorphism ONTO the selected literal
-- subgraph. No condition is imposed on unselected extra host edges.
structure CopyWitness {k : Kind} {U V C : Type} (F : Graph k U C) (G : Graph k V C)
    (S : Subgraph G) where
  map : U → V
  inj : ∀ u v, map u=map v → u=v
  image : ∀ v, S.verts v ↔ ∃ u, map u=v
  color : ∀ u, G.vertexColor (map u)=F.vertexColor u
  edge : ∀ u v c, F.edgeColor u v=some c ↔
    S.edges (map u) (map v) ∧ G.edgeColor (map u) (map v)=some c

def IsCopy {k : Kind} {U V C : Type} (F : Graph k U C) (G : Graph k V C) (S : Subgraph G) : Prop :=
  Nonempty (CopyWitness F G S)

theorem some_of_ne_none {C : Type} (o : Option C) (h : o≠none) : ∃ c, o=some c := by
  cases o with
  | none => exact False.elim (h rfl)
  | some c => exact ⟨c,rfl⟩

theorem CopyWitness.incident_iff {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F G S) (u : U) : F.incident u ↔ S.incident (w.map u) := by
  constructor
  · rintro ⟨v,hv⟩
    cases hv with
    | inl h =>
      obtain ⟨c,hc⟩ := some_of_ne_none _ h
      exact ⟨w.map v,Or.inl ((w.edge u v c).mp hc).1⟩
    | inr h =>
      obtain ⟨c,hc⟩ := some_of_ne_none _ h
      exact ⟨w.map v,Or.inr ((w.edge v u c).mp hc).1⟩
  · rintro ⟨x,hx⟩
    cases hx with
    | inl he =>
      have hxv := (S.valid _ _ he).2.1
      obtain ⟨v,hv⟩ := (w.image x).mp hxv
      obtain ⟨c,hc⟩ := some_of_ne_none _ (S.valid _ _ he).2.2
      rw [← hv] at he hc
      have hh := (w.edge u v c).mpr ⟨he,hc⟩
      exact ⟨v,Or.inl (by rw [hh]; simp)⟩
    | inr he =>
      have hxv := (S.valid _ _ he).1
      obtain ⟨v,hv⟩ := (w.image x).mp hxv
      obtain ⟨c,hc⟩ := some_of_ne_none _ (S.valid _ _ he).2.2
      rw [← hv] at he hc
      have hh := (w.edge v u c).mpr ⟨he,hc⟩
      exact ⟨v,Or.inr (by rw [hh]; simp)⟩

-- Deleting all isolated selected vertices from a literal F-copy gives a
-- literal copy of the exact source edge-containing core.
def CopyWitness.restrictCore {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F G S) : CopyWitness F.core G S.core where
  map u := w.map u.val
  inj u v h := Subtype.ext (w.inj u.val v.val h)
  image x := by
    constructor
    · intro hx
      have hxs : S.verts x := incident_selected S hx
      obtain ⟨u,hu⟩ := (w.image x).mp hxs
      have hu' : F.incident u := (w.incident_iff u).mpr (hu ▸ hx)
      exact ⟨⟨u,hu'⟩,hu⟩
    · rintro ⟨u,hu⟩
      have hi := (w.incident_iff u.val).mp u.property
      exact hu ▸ hi
  color u := w.color u.val
  edge u v c := w.edge u.val v.val c

-- A literal core copy has no isolated selected vertices.
theorem CopyWitness.core_noisolates {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F.core G S) : ∀ x, S.verts x ↔ S.incident x := by
  intro x
  constructor
  · intro hx
    obtain ⟨v,hv⟩ := (w.image x).mp hx
    have hi := (w.incident_iff v).mp (core_all_incident F v)
    exact hv ▸ hi
  · exact incident_selected S

-- Isolate placement is a witness of a matching by color, disjoint from
-- the core vertices. Its IMAGE (not the map itself) is the selected set.
structure Placement {k : Kind} {U V C : Type} (F : Graph k U C) {G : Graph k V C}
    (S : Subgraph G) (I : V→Prop) where
  map : IsolateVertex F → V
  inj : ∀ u v, map u=map v → u=v
  image : ∀ x, I x ↔ ∃ u, map u=x
  disjoint : ∀ x, I x → ¬S.verts x
  color : ∀ u, G.vertexColor (map u)=F.vertexColor u.val

def Subgraph.augment {k : Kind} {V C : Type} {G : Graph k V C}
    (S : Subgraph G) (I : V→Prop) : Subgraph G where
  verts v := S.verts v ∨ I v
  edges := S.edges
  valid u v h := ⟨Or.inl (S.valid u v h).1,Or.inl (S.valid u v h).2.1,(S.valid u v h).2.2⟩
  symmetric := S.symmetric

-- Augmenting a literal core with any color-matched disjoint isolate set
-- gives a literal F-copy. Extra host edges incident to the new vertices
-- are irrelevant because the selected edge set remains unchanged.
theorem augment_isCopy {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} {I : V→Prop} (w : CopyWitness F.core G S) (z : Placement F S I) :
    IsCopy F G (S.augment I) := by
  classical
  let f : U→V := fun u => if h : F.incident u then w.map ⟨u,h⟩ else z.map ⟨u,h⟩
  have fc : ∀ u (h : F.incident u), f u = w.map ⟨u,h⟩ := by intro u h; simp [f,h]
  have fi : ∀ u (h : ¬ F.incident u), f u = z.map ⟨u,h⟩ := by intro u h; simp [f,h]
  have fv : ∀ u (h : F.incident u), S.verts (f u) := by
    intro u h; rw [fc u h]; exact (w.image _).mpr ⟨⟨u,h⟩,rfl⟩
  have fI : ∀ u (h : ¬ F.incident u), I (f u) := by
    intro u h; rw [fi u h]; exact (z.image _).mpr ⟨⟨u,h⟩,rfl⟩
  have fnot : ∀ u, S.verts (f u) → F.incident u := by
    intro u h
    by_cases hi : F.incident u
    · exact hi
    · exact False.elim (z.disjoint _ (fI u hi) h)
  refine ⟨{map:=f,inj:=?_,image:=?_,color:=?_,edge:=?_}⟩
  · intro u v he
    by_cases hu : F.incident u
    · by_cases hv : F.incident v
      · have hh : w.map ⟨u,hu⟩=w.map ⟨v,hv⟩ := (fc u hu).symm.trans (he.trans (fc v hv))
        exact congrArg Subtype.val (w.inj _ _ hh)
      · exact False.elim (z.disjoint _ (fI v hv) (he ▸ fv u hu))
    · by_cases hv : F.incident v
      · exact False.elim (z.disjoint _ (fI u hu) (he.symm ▸ fv v hv))
      · have hh : z.map ⟨u,hu⟩=z.map ⟨v,hv⟩ := (fi u hu).symm.trans (he.trans (fi v hv))
        exact congrArg Subtype.val (z.inj _ _ hh)
  · intro x
    change S.verts x ∨ I x ↔ ∃ u, f u=x
    constructor
    · intro hx
      cases hx with
      | inl hs =>
        obtain ⟨u,hu⟩ := (w.image x).mp hs
        exact ⟨u.val,(fc u.val u.property).trans hu⟩
      | inr hi =>
        obtain ⟨u,hu⟩ := (z.image x).mp hi
        exact ⟨u.val,(fi u.val u.property).trans hu⟩
    · rintro ⟨u,hu⟩
      rw [← hu]
      by_cases h : F.incident u
      · exact Or.inl (fv u h)
      · exact Or.inr (fI u h)
  · intro u
    by_cases h : F.incident u
    · rw [fc u h]; exact w.color ⟨u,h⟩
    · rw [fi u h]; exact z.color ⟨u,h⟩
  · intro u v c
    change F.edgeColor u v=some c ↔ S.edges (f u) (f v) ∧ G.edgeColor (f u) (f v)=some c
    constructor
    · intro he
      have hn : F.edgeColor u v≠none := by rw [he]; simp
      have hu : F.incident u := ⟨v,Or.inl hn⟩
      have hv : F.incident v := ⟨u,Or.inr hn⟩
      rw [fc u hu,fc v hv]
      exact (w.edge ⟨u,hu⟩ ⟨v,hv⟩ c).mp he
    · rintro ⟨hs,hc⟩
      have hu := fnot u (S.valid _ _ hs).1
      have hv := fnot v (S.valid _ _ hs).2.1
      rw [fc u hu,fc v hv] at hs hc
      exact (w.edge ⟨u,hu⟩ ⟨v,hv⟩ c).mpr ⟨hs,hc⟩

-- Conversely the selected isolate set of any literal copy carries a
-- color-preserving placement of precisely the source isolates.
def CopyWitness.isolatePlacement {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F G S) : Placement F S.core S.isolated where
  map u := w.map u.val
  inj u v h := Subtype.ext (w.inj u.val v.val h)
  image x := by
    constructor
    · rintro ⟨hs,hi⟩
      obtain ⟨u,hu⟩ := (w.image x).mp hs
      have hu' : ¬ F.incident u := by
        intro h
        exact hi (hu ▸ (w.incident_iff u).mp h)
      exact ⟨⟨u,hu'⟩,hu⟩
    · rintro ⟨u,hu⟩
      refine ⟨(w.image x).mpr ⟨u.val,hu⟩,?_⟩
      intro hi
      exact u.property ((w.incident_iff u.val).mpr (hu ▸ hi))
  disjoint x hx := hx.2
  color u := w.color u.val

-- A literal subgraph is reconstructed uniquely from its incident vertices,
-- selected edges and isolated selected vertices.
theorem core_augment_isolated {k : Kind} {V C : Type} {G : Graph k V C} (S : Subgraph G) :
    S.core.augment S.isolated = S := by
  classical
  apply subgraph_ext
  · intro v
    change S.incident v ∨ (S.verts v ∧ ¬S.incident v) ↔ S.verts v
    constructor
    · intro h; exact h.elim (incident_selected S) And.left
    · intro h
      by_cases hi : S.incident v
      · exact Or.inl hi
      · exact Or.inr ⟨h,hi⟩
  · intro u v; rfl

structure Decoration {k : Kind} {U V C : Type} (F : Graph k U C) (G : Graph k V C) where
  core : Subgraph G
  coreCopy : IsCopy F.core G core
  isolates : V→Prop
  placement : Nonempty (Placement F core isolates)

def Decoration.augment {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    (d : Decoration F G) : Subgraph G := d.core.augment d.isolates

theorem Decoration.isCopy {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    (d : Decoration F G) : IsCopy F G d.augment := by
  obtain ⟨w⟩ := d.coreCopy
  obtain ⟨z⟩ := d.placement
  exact augment_isCopy w z

theorem Decoration.recover_core {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    (d : Decoration F G) : d.augment.core=d.core := by
  obtain ⟨w⟩ := d.coreCopy
  apply subgraph_ext
  · intro v
    exact (w.core_noisolates v).symm
  · intro u v; rfl

theorem Decoration.recover_isolates {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    (d : Decoration F G) (v : V) : d.augment.isolated v ↔ d.isolates v := by
  obtain ⟨w⟩ := d.coreCopy
  obtain ⟨z⟩ := d.placement
  change (d.core.verts v ∨ d.isolates v) ∧ ¬d.core.incident v ↔ d.isolates v
  constructor
  · rintro ⟨hs,hi⟩
    exact hs.elim (fun h => False.elim (hi ((w.core_noisolates v).mp h))) id
  · intro hi
    exact ⟨Or.inr hi,fun h => z.disjoint v hi (incident_selected d.core h)⟩

theorem decoration_ext {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    (d e : Decoration F G) (hc : d.core=e.core) (hi : ∀ v, d.isolates v ↔ e.isolates v) : d=e := by
  cases d with
  | mk dc dh di dp =>
    cases e with
    | mk ec eh ei ep =>
      change dc=ec at hc
      subst ec
      have hh : di=ei := funext (fun v => propext (hi v))
      subst ei
      rfl

theorem Decoration.augment_injective {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    (d e : Decoration F G) (h : d.augment=e.augment) : d=e := by
  apply decoration_ext
  · rw [← d.recover_core,← e.recover_core,h]
  · intro v
    rw [← d.recover_isolates v,← e.recover_isolates v,h]

-- Exact literal-copy correspondence: one unique core and one unique
-- selected isolate SET, even if several isomorphisms or placements witness
-- those choices. This is the graph-level basis for the affine count law.
theorem isCopy_iff_unique_decoration {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    (S : Subgraph G) : IsCopy F G S ↔
      ∃ d : Decoration F G, d.augment=S ∧ ∀ e : Decoration F G, e.augment=S → e=d := by
  constructor
  · rintro ⟨w⟩
    let d : Decoration F G := ⟨S.core,⟨w.restrictCore⟩,S.isolated,⟨w.isolatePlacement⟩⟩
    have hd : d.augment=S := core_augment_isolated S
    exact ⟨d,hd,fun e he => e.augment_injective d (he.trans hd.symm)⟩
  · rintro ⟨d,hd,_⟩
    rw [← hd]
    exact d.isCopy

#print axioms CopyWitness.incident_iff
#print axioms CopyWitness.restrictCore
#print axioms augment_isCopy
#print axioms CopyWitness.isolatePlacement
#print axioms Decoration.augment_injective
#print axioms isCopy_iff_unique_decoration
end PaletteGraphModel38
