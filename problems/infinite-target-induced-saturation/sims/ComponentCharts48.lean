import Std

namespace ComponentCharts48
universe u v w z

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {a b}, adj a b → adj b a
  loopless : ∀ a, ¬ adj a a

structure Emb {V : Type u} {W : Type v} (H : Graph V) (G : Graph W) where
  fn : V → W
  inj : ∀ {a b}, fn a = fn b → a = b
  adj_iff : ∀ a b, H.adj a b ↔ G.adj (fn a) (fn b)

/-- Finite walks, allowing the empty walk. -/
inductive Walk {V : Type u} (G : Graph V) : V → V → Prop
  | nil (a : V) : Walk G a a
  | step {a b c : V} : G.adj a b → Walk G b c → Walk G a c

/-- Edges cannot cross components of a disjoint-union chart, so neither can
    a finite walk. -/
theorem walk_same_piece {V : Type u} {I : Type v} {G : Graph V}
    (piece : V → I) (same : ∀ a b, G.adj a b → piece a = piece b)
    {a b : V} (h : Walk G a b) : piece a = piece b := by
  induction h with
  | nil => rfl
  | @step a b c e w ih => exact (same a b e).trans ih

theorem walk_map {U : Type u} {V : Type v} {F : Graph U} {B : Graph V}
    (e : Emb F B) {a b : U} (h : Walk F a b) : Walk B (e.fn a) (e.fn b) := by
  induction h with
  | nil => exact .nil _
  | @step a b c ha w ih => exact .step ((e.adj_iff _ _).mp ha) ih

/-- Abstract chart axioms: different pieces are anticomplete in both graphs;
    in a single piece, incompatible paths are joined, and compatible paths
    project injectively and preserve adjacency. Roots may be represented by
    distinguished compatible singleton labels. -/
structure Chart {V : Type u} {W : Type v} {I : Type w} (B : Graph V) (J : Graph W) where
  piece : V → I
  basePiece : W → I
  label : V → W
  labelPiece : ∀ x, basePiece (label x) = piece x
  noCrossB : ∀ a b, piece a ≠ piece b → ¬ B.adj a b
  noCrossJ : ∀ a b, basePiece a ≠ basePiece b → ¬ J.adj a b
  compat : V → V → Prop
  joinIncompatible : ∀ a b, piece a = piece b → ¬ compat a b → B.adj a b
  injectiveCompatible : ∀ a b, piece a = piece b → compat a b → label a = label b → a = b
  preserveCompatible : ∀ a b, piece a = piece b → compat a b → (B.adj a b ↔ J.adj (label a) (label b))

/-- Local abundance hypothesis. The witness is in the connected component
    of the first vertex. The cardinal argument supplies this witness outside
    all common prefixes and roots in the concrete tree. -/
theorem component_compatible {U : Type u} {V : Type v} {W : Type w} {I : Type z}
    {F : Graph U} {B : Graph V} {J : Graph W} (e : Emb F B) (C : Chart B J (I:=I))
    (witness : ∀ a b, F.adj a b → ¬ C.compat (e.fn a) (e.fn b) →
       ∃ x, Walk F a x ∧ ¬ F.adj a x ∧ ¬ F.adj b x ∧
          ¬ (C.compat (e.fn a) (e.fn x) ∧ C.compat (e.fn b) (e.fn x))) :
    ∀ a b, C.piece (e.fn a) = C.piece (e.fn b) → C.compat (e.fn a) (e.fn b) := by
  intro a b same
  apply Classical.byContradiction
  intro h
  have edge : F.adj a b := (e.adj_iff _ _).mpr (C.joinIncompatible _ _ same h)
  obtain ⟨x,wx,hax,hbx,hbad⟩ := witness a b edge h
  have sameEdge : ∀ p q, B.adj p q → C.piece p = C.piece q := by
    intro p q he
    apply Classical.byContradiction
    intro hd
    exact C.noCrossB p q hd he
  have sax := walk_same_piece C.piece sameEdge (walk_map e wx)
  have sbx := same.symm.trans sax
  apply hbad
  constructor
  · apply Classical.byContradiction
    intro hc
    exact hax ((e.adj_iff _ _).mpr (C.joinIncompatible _ _ sax hc))
  · apply Classical.byContradiction
    intro hc
    exact hbx ((e.adj_iff _ _).mpr (C.joinIncompatible _ _ sbx hc))

/-- Pairwise compatibility inside occupied pieces implies the entire copy
    projects to the unexpanded base, even for arbitrarily many pieces. -/
theorem project_component_charts {U : Type u} {V : Type v} {W : Type w} {I : Type z}
    {F : Graph U} {B : Graph V} {J : Graph W} (e : Emb F B) (C : Chart B J (I:=I))
    (ok : ∀ a b, C.piece (e.fn a) = C.piece (e.fn b) → C.compat (e.fn a) (e.fn b)) :
    Nonempty (Emb F J) := by
  refine ⟨⟨fun a => C.label (e.fn a), ?_, ?_⟩⟩
  · intro a b hl
    have hs : C.piece (e.fn a) = C.piece (e.fn b) := by
      rw [← C.labelPiece, ← C.labelPiece, hl]
    exact e.inj (C.injectiveCompatible _ _ hs (ok a b hs) hl)
  · intro a b
    by_cases hs : C.piece (e.fn a) = C.piece (e.fn b)
    · exact (e.adj_iff _ _).trans (C.preserveCompatible _ _ hs (ok a b hs))
    · have ht : C.basePiece (C.label (e.fn a)) ≠ C.basePiece (C.label (e.fn b)) := by
        simpa only [C.labelPiece]
      constructor
      · intro hf
        exact False.elim (C.noCrossB _ _ hs ((e.adj_iff _ _).mp hf))
      · intro hj
        exact False.elim (C.noCrossJ _ _ ht hj)

/-- Semantic combination: no copy of F can appear in the componentwise
    chart when the base is F-free and the local witness criterion holds. -/
theorem component_charts_free {U : Type u} {V : Type v} {W : Type w} {I : Type z}
    {F : Graph U} {B : Graph V} {J : Graph W} (C : Chart B J (I:=I))
    (free : ¬ Nonempty (Emb F J))
    (witness : ∀ e : Emb F B, ∀ a b, F.adj a b → ¬ C.compat (e.fn a) (e.fn b) →
       ∃ x, Walk F a x ∧ ¬ F.adj a x ∧ ¬ F.adj b x ∧
          ¬ (C.compat (e.fn a) (e.fn x) ∧ C.compat (e.fn b) (e.fn x))) :
    ¬ Nonempty (Emb F B) := by
  intro ⟨e⟩
  exact free (project_component_charts e C (component_compatible e C (witness e)))

#print axioms walk_same_piece
#print axioms walk_map
#print axioms component_compatible
#print axioms project_component_charts
#print axioms component_charts_free
end ComponentCharts48
