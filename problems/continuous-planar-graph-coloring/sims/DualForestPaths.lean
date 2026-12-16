import Std

/-!
A finite-path kernel for the dual-forest face component bound.
The topology supplies: (i) connected face dual, (ii) leaf-rotation
bypasses, (iii) two sides of each primal edge contain its endpoints,
(iv) each triangular face is a clique on its incident vertices.
The theorem below proves the combinatorial path and representative
counting consequences, without axiomatizing a cardinality inequality.
-/
namespace DualForestPaths

universe u v w

inductive Reach {A : Type u} (R : A → A → Prop) : A → A → Prop
  | refl (a : A) : Reach R a a
  | cons {a b c : A} : R a b → Reach R b c → Reach R a c

namespace Reach
variable {A : Type u} {R S : A → A → Prop} {a b c : A}

theorem single (h : R a b) : Reach R a b := .cons h (.refl b)

theorem trans (h : Reach R a b) (k : Reach R b c) : Reach R a c := by
  induction h with
  | refl _ => exact k
  | cons h _ ih => exact .cons h (ih k)

theorem replace (h : Reach R a b)
    (f : ∀ {x y}, R x y → Reach S x y) : Reach S a b := by
  induction h with
  | refl a => exact .refl a
  | cons h _ ih => exact trans (f h) ih

theorem mono (h : Reach R a b) (f : ∀ {x y}, R x y → S x y) : Reach S a b :=
  replace h (fun k => single (f k))

theorem symm (h : Reach R a b) (s : ∀ {x y}, R x y → R y x) : Reach R b a := by
  induction h with
  | refl a => exact .refl a
  | cons h _ ih => exact trans ih (single (s h))

end Reach

variable {F : Type u} {E : Type v} {V : Type w}

def Adj (ends : E → F × F) (active : E → Prop) (x y : F) : Prop :=
  ∃ e, active e ∧ ((x = (ends e).1 ∧ y = (ends e).2) ∨
    (x = (ends e).2 ∧ y = (ends e).1))

def OpenAdj (ends : E → F × F) (closed : List E) : F → F → Prop :=
  Adj ends (fun e => e ∉ closed)

theorem adj_symm {ends : E → F × F} {active : E → Prop} {x y : F}
    (h : Adj ends active x y) : Adj ends active y x := by
  rcases h with ⟨e, he, h⟩
  rcases h with ⟨hx, hy⟩ | ⟨hx, hy⟩
  · exact ⟨e, he, Or.inr ⟨hy,hx⟩⟩
  · exact ⟨e, he, Or.inl ⟨hy,hx⟩⟩

def LocalBypass (ends : E → F × F) (inc : E → V → Prop) (e : E) (v : V) : Prop :=
  Reach (Adj ends (fun d => d ≠ e ∧ inc d v)) (ends e).1 (ends e).2

/-- Reverse leaf-removal order: a new forbidden forest edge has a leaf
endpoint untouched by the already forbidden forest, and the face
rotation at that leaf supplies an alternate path around the edge. -/
inductive LeafOrder (ends : E → F × F) (inc : E → V → Prop) : List E → Prop
  | nil : LeafOrder ends inc []
  | cons {e : E} {es : List E} {v : V} :
      inc e v → (∀ d, d ∈ es → ¬ inc d v) → LocalBypass ends inc e v →
      LeafOrder ends inc es → LeafOrder ends inc (e :: es)

/-- Forbidding the duals of a primal forest in leaf-removal order
preserves every existing dual connection. -/
theorem forest_preserves_reach {ends : E → F × F} {inc : E → V → Prop}
    {es : List E} (ord : LeafOrder ends inc es) {a b : F}
    (h : Reach (OpenAdj ends []) a b) : Reach (OpenAdj ends es) a b := by
  induction ord with
  | nil => exact h
  | @cons e es v _ hleaf hb _ ih =>
    have hb' : Reach (OpenAdj ends (e :: es)) (ends e).1 (ends e).2 := by
      apply Reach.mono hb
      intro x y hd
      rcases hd with ⟨d, ⟨hne, hv⟩, hxy⟩
      refine ⟨d, ?_, hxy⟩
      intro hmem
      rcases List.mem_cons.mp hmem with he | hs
      · exact hne he
      · exact hleaf d hs hv
    apply Reach.replace ih
    intro x y hd
    rcases hd with ⟨d, hd, hxy⟩
    classical
    by_cases hde : d = e
    · subst d
      rcases hxy with ⟨hx,hy⟩ | ⟨hx,hy⟩
      · simpa [hx,hy] using hb'
      · simpa [hx,hy] using (Reach.symm hb' (fun k => adj_symm k))
    · apply Reach.single
      refine ⟨d, ?_, hxy⟩
      intro hmem
      rcases List.mem_cons.mp hmem with he | hs
      · exact hde he
      · exact hd hs

/-- A symmetric graph with one extra undirected edge. -/
def AddEdge (R : F → F → Prop) (p q : F) (x y : F) : Prop :=
  R x y ∨ (x = p ∧ y = q) ∨ (x = q ∧ y = p)

/-- Every path after adding one edge can be shortened to use that edge
at most once, even when the supplied path revisits it. -/
theorem add_edge_cases {R : F → F → Prop} (p q : F) {x y : F}
    (h : Reach (AddEdge R p q) x y) :
    Reach R x y ∨ (Reach R x p ∧ Reach R q y) ∨ (Reach R x q ∧ Reach R p y) := by
  induction h with
  | refl x => exact Or.inl (.refl x)
  | @cons a b c step _ ih =>
    rcases step with r | hpq | hqp
    · rcases ih with h | ⟨hp,hq⟩ | ⟨hq,hp⟩
      · exact Or.inl (.cons r h)
      · exact Or.inr (Or.inl ⟨.cons r hp,hq⟩)
      · exact Or.inr (Or.inr ⟨.cons r hq,hp⟩)
    · rcases hpq with ⟨rfl,rfl⟩
      rcases ih with h | ⟨hp,hq⟩ | ⟨hq,hp⟩
      · exact Or.inr (Or.inl ⟨.refl _,h⟩)
      · exact Or.inr (Or.inl ⟨.refl _,hq⟩)
      · exact Or.inl hp
    · rcases hqp with ⟨rfl,rfl⟩
      rcases ih with h | ⟨hp,hq⟩ | ⟨hq,hp⟩
      · exact Or.inr (Or.inr ⟨.refl _,h⟩)
      · exact Or.inl hq
      · exact Or.inr (Or.inr ⟨.refl _,hp⟩)

/-- A list meets all connected components; duplicates allowed. -/
def CoveredBy (R : F → F → Prop) (reps : List F) : Prop :=
  ∀ x, ∃ y, y ∈ reps ∧ Reach R x y

/-- Deleting one undirected edge requires at most one additional
representative. The proof uses paths, not a component-count axiom. -/
theorem cover_delete_one {R : F → F → Prop} (p q : F) {reps : List F}
    (h : CoveredBy (AddEdge R p q) reps) :
    ∃ t, CoveredBy R (t :: reps) := by
  obtain ⟨r, hr, hp⟩ := h p
  have hr' : Reach R p r ∨ Reach R q r := by
    rcases add_edge_cases p q hp with h | ⟨_,h⟩ | ⟨_,h⟩
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inl h
  rcases hr' with hpr | hqr
  · refine ⟨q, ?_⟩
    intro x
    obtain ⟨y, hy, hx⟩ := h x
    rcases add_edge_cases p q hx with hxy | ⟨hxp,_⟩ | ⟨hxq,_⟩
    · exact ⟨y,List.mem_cons_of_mem _ hy,hxy⟩
    · exact ⟨r,List.mem_cons_of_mem _ hr,Reach.trans hxp hpr⟩
    · exact ⟨q,List.mem_cons_self, hxq⟩
  · refine ⟨p, ?_⟩
    intro x
    obtain ⟨y, hy, hx⟩ := h x
    rcases add_edge_cases p q hx with hxy | ⟨hxp,_⟩ | ⟨hxq,_⟩
    · exact ⟨y,List.mem_cons_of_mem _ hy,hxy⟩
    · exact ⟨p,List.mem_cons_self, hxp⟩
    · exact ⟨r,List.mem_cons_of_mem _ hr,Reach.trans hxq hqr⟩

/-- Lift the one-edge deletion theorem to a labelled multigraph. -/
theorem cover_delete_label (ends : E → F × F) (e : E) (closed : List E)
    {reps : List F} (h : CoveredBy (OpenAdj ends closed) reps) :
    ∃ t, CoveredBy (OpenAdj ends (e :: closed)) (t :: reps) := by
  apply cover_delete_one (ends e).1 (ends e).2
  intro x
  obtain ⟨y,hy,hxy⟩ := h x
  refine ⟨y,hy,Reach.mono hxy ?_⟩
  intro a b hd
  rcases hd with ⟨d, hd, hpair⟩
  classical
  by_cases hde : d = e
  · subst d
    exact Or.inr hpair
  · exact Or.inl ⟨d, (fun hm => by
      rcases List.mem_cons.mp hm with he | hs
      · exact hde he
      · exact hd hs), hpair⟩

/-- Deleting a list of k further edge labels increases the size of a
component-representative list by at most k. -/
theorem cover_delete_list (ends : E → F × F) (extra closed : List E)
    {reps : List F} (h : CoveredBy (OpenAdj ends closed) reps) :
    ∃ reps', reps'.length = reps.length + extra.length ∧
      CoveredBy (OpenAdj ends (extra ++ closed)) reps' := by
  induction extra with
  | nil => exact ⟨reps, by simp, by simpa using h⟩
  | cons e es ih =>
    obtain ⟨reps',hlen,hcover⟩ := ih
    obtain ⟨t, ht⟩ := cover_delete_label ends e (es ++ closed) hcover
    exact ⟨t :: reps', by simp [hlen]; omega, by simpa using ht⟩

/-- Dual connectivity after deletion of a forest and k surplus edges:
there is a component-representative list of length k+1. -/
theorem dual_component_bound (ends : E → F × F) (inc : E → V → Prop)
    (forest extra : List E) (ord : LeafOrder ends inc forest) (root : F)
    (conn : ∀ a b, Reach (OpenAdj ends []) a b) :
    ∃ reps : List F, reps.length = extra.length + 1 ∧
      CoveredBy (OpenAdj ends (extra ++ forest)) reps := by
  have h : CoveredBy (OpenAdj ends forest) [root] := by
    intro x
    exact ⟨root, by simp, forest_preserves_reach ord (conn x root)⟩
  obtain ⟨reps,hlen,hcover⟩ := cover_delete_list ends extra forest h
  exact ⟨reps, by simp at hlen; omega, hcover⟩

/-- Paths of the induced graph on good vertices, allowing zero-length
paths only at the given endpoints. -/
def GoodAdj (P : V → V → Prop) (good : V → Prop) (x y : V) : Prop :=
  P x y ∧ good x ∧ good y

/-- The non-marked vertices in a dual face component are connected in
the induced primal graph: each crossing has a shared non-marked
endpoint and every triangular face is a clique. -/
theorem lift_face_path {D : F → F → Prop} {P : V → V → Prop}
    {good : V → Prop} {mem : F → V → Prop}
    (cross : ∀ {f g}, D f g → ∃ z, good z ∧ mem f z ∧ mem g z)
    (clique : ∀ f x y, good x → good y → mem f x → mem f y → x = y ∨ P x y)
    {f g : F} (h : Reach D f g) :
    ∀ x y, good x → good y → mem f x → mem g y → Reach (GoodAdj P good) x y := by
  have within : ∀ f x y, good x → good y → mem f x → mem f y →
      Reach (GoodAdj P good) x y := by
    intro f x y hx hy hfx hfy
    rcases clique f x y hx hy hfx hfy with heq | hp
    · subst y
      exact .refl x
    · exact Reach.single ⟨hp,hx,hy⟩
  induction h with
  | refl f => exact within f
  | @cons f g hfd step _ ih =>
    intro x y hx hy hfx hgy
    obtain ⟨z,hz,hfz,hgz⟩ := cross step
    exact Reach.trans (within f x z hx hz hfx hfz) (ih z y hz hy hgz hgy)

/-- A dual path starting at a face incident with a good vertex ends in
such a face. This is needed to discard representatives of all-marked
triangles without changing the component bound. -/
theorem face_path_end_good {D : F → F → Prop} {good : V → Prop} {mem : F → V → Prop}
    (cross : ∀ {f g}, D f g → ∃ z, good z ∧ mem f z ∧ mem g z)
    {f g : F} (h : Reach D f g) (hf : ∃ z, good z ∧ mem f z) :
    ∃ z, good z ∧ mem g z := by
  induction h with
  | refl _ => exact hf
  | cons step _ ih =>
    obtain ⟨z,hz,_,hgz⟩ := cross step
    exact ih ⟨z,hz,hgz⟩

noncomputable def pickGood (good : V → Prop) (mem : F → V → Prop) (f : F) : Option V := by
  classical
  exact if h : ∃ z, good z ∧ mem f z then some (Classical.choose h) else none

theorem pickGood_spec {good : V → Prop} {mem : F → V → Prop} {f : F}
    (h : ∃ z, good z ∧ mem f z) :
    ∃ z, pickGood good mem f = some z ∧ good z ∧ mem f z := by
  classical
  refine ⟨Classical.choose h, ?_, Classical.choose_spec h⟩
  unfold pickGood
  simp [h]

/-- Move a dual representative list to a primal representative list of
no greater size. The graph in the conclusion is the induced good graph,
not the full primal graph. -/
theorem primal_component_bound {D : F → F → Prop} {P : V → V → Prop}
    {good : V → Prop} {mem : F → V → Prop}
    (cross : ∀ {f g}, D f g → ∃ z, good z ∧ mem f z ∧ mem g z)
    (clique : ∀ f x y, good x → good y → mem f x → mem f y → x = y ∨ P x y)
    (incident : ∀ x, good x → ∃ f, mem f x)
    {reps : List F} (h : CoveredBy D reps) :
    ∃ vs : List V, vs.length ≤ reps.length ∧
      ∀ x, good x → ∃ y, y ∈ vs ∧ good y ∧ Reach (GoodAdj P good) x y := by
  classical
  refine ⟨reps.filterMap (pickGood good mem), List.length_filterMap_le _ _, ?_⟩
  intro x hx
  obtain ⟨f,hfx⟩ := incident x hx
  obtain ⟨g,hg,hfg⟩ := h f
  obtain ⟨y,hpick,hy,hgy⟩ := pickGood_spec (face_path_end_good (D := D) (good := good) (mem := mem) (@cross) hfg ⟨x,hx,hfx⟩)
  exact ⟨y, List.mem_filterMap.mpr ⟨g,hg,hpick⟩, hy,
    lift_face_path (D := D) (P := P) (good := good) (mem := mem) (@cross) clique hfg x y hx hy hfx hgy⟩

/-- Main finite combinatorial theorem underlying c_i ≤ beta_i+1.
A spanning forest of the marked induced graph is supplied in reverse
leaf-removal order. `extra` is precisely the list of surplus marked
edges; its length is the marked graph's cycle rank. The conclusion is
an explicit component-hitting list of at most beta+1 good vertices.
No embedding or Euler theorem is asserted by this Lean declaration. -/
theorem triangular_dual_component_bound (ends : E → F × F) (inc : E → V → Prop)
    (P : V → V → Prop) (good : V → Prop) (mem : F → V → Prop)
    (forest extra : List E) (ord : LeafOrder ends inc forest) (root : F)
    (conn : ∀ a b, Reach (OpenAdj ends []) a b)
    (edgeGood : ∀ e, e ∉ extra ++ forest → ∃ z, good z ∧ inc e z)
    (edgeSides : ∀ e z, inc e z → mem (ends e).1 z ∧ mem (ends e).2 z)
    (clique : ∀ f x y, good x → good y → mem f x → mem f y → x = y ∨ P x y)
    (incident : ∀ x, good x → ∃ f, mem f x) :
    ∃ vs : List V, vs.length ≤ extra.length + 1 ∧
      ∀ x, good x → ∃ y, y ∈ vs ∧ good y ∧ Reach (GoodAdj P good) x y := by
  have cross : ∀ {f g}, OpenAdj ends (extra ++ forest) f g →
      ∃ z, good z ∧ mem f z ∧ mem g z := by
    intro f g h
    rcases h with ⟨e, he, hp⟩
    obtain ⟨z,hz,hi⟩ := edgeGood e he
    obtain ⟨hleft,hright⟩ := edgeSides e z hi
    rcases hp with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨z,hz,hleft,hright⟩
    · exact ⟨z,hz,hright,hleft⟩
  obtain ⟨reps, hlen, hcover⟩ := dual_component_bound ends inc forest extra ord root conn
  obtain ⟨vs,hvs,hprimal⟩ := primal_component_bound (D := OpenAdj ends (extra ++ forest)) (P := P) (good := good) (mem := mem) (@cross) clique incident hcover
  exact ⟨vs, by omega, hprimal⟩

#print axioms forest_preserves_reach
#print axioms cover_delete_one
#print axioms triangular_dual_component_bound

end DualForestPaths
