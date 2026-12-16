/-!
Formal signature certificates for hypergraph incidence cones. B is the branch
set; E is a family of distinct hyperedges, each with at least two branch
neighbors; root is adjacent to every branch, and each sink is adjacent to its
hyperedge. The distance table is exact when share records nonempty
intersection. The first theorem proves the branch-gate DRS; the second proves
the sink-gate tree case under the listed incidence consequences.
-/
inductive Vertex (V E : Type) where
  | root
  | branch : V → Vertex V E
  | sink : E → Vertex V E
  deriving DecidableEq

namespace ConeTreeDRS
variable {V E : Type} [DecidableEq V] [DecidableEq E]

def dist (inc : E → V → Bool) (share : E → E → Bool) : Vertex V E → Vertex V E → Nat
  | .root, .root => 0
  | .root, .branch _ => 1
  | .branch _, .root => 1
  | .root, .sink _ => 2
  | .sink _, .root => 2
  | .branch u, .branch v => if u = v then 0 else 2
  | .branch v, .sink e => if inc e v then 1 else 3
  | .sink e, .branch v => if inc e v then 1 else 3
  | .sink e, .sink f => if e = f then 0 else if share e f then 2 else 4

def gap (inc : E → V → Bool) (share : E → E → Bool)
    (x y z : Vertex V E) : Int := (dist inc share x z : Int) - dist inc share y z

def inMarks (z : Vertex V E) : Prop := z = .root ∨ ∃ v, z = .branch v

def DoublyResolves (inc : E → V → Bool) (share : E → E → Bool)
    (x y : Vertex V E) : Prop :=
  ∃ z w, inMarks z ∧ inMarks w ∧
    gap inc share x y z ≠ gap inc share x y w

theorem cone_subdivision_drs
    (inc : E → V → Bool) (share : E → E → Bool)
    (hEndpoint : ∀ e, ∃ v, inc e v = true)
    (hSecond : ∀ e v, inc e v = true → ∃ w, w ≠ v ∧ inc e w = true)
    (hDistinctEdges : ∀ e f, e ≠ f → ∃ v, inc e v = true ∧ inc f v = false) :
    ∀ x y : Vertex V E, x ≠ y → DoublyResolves inc share x y := by
  intro x y hxy
  cases x with
  | root =>
    cases y with
    | root => exact False.elim (hxy rfl)
    | branch v =>
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist]
    | sink e =>
      obtain ⟨v, hv⟩ := hEndpoint e
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist, hv]
  | branch u =>
    cases y with
    | root =>
      refine ⟨.root, .branch u, Or.inl rfl, Or.inr ⟨u, rfl⟩, ?_⟩
      simp [gap, dist]
    | branch v =>
      have huv : u ≠ v := by intro h; apply hxy; cases h; rfl
      refine ⟨.root, .branch u, Or.inl rfl, Or.inr ⟨u, rfl⟩, ?_⟩
      simp [gap, dist, Ne.symm huv]
    | sink e =>
      obtain ⟨u', hu'⟩ := hEndpoint e
      obtain ⟨w, hwne, hw⟩ := hSecond e u' hu'
      by_cases hu : u = u'
      · subst u
        refine ⟨.root, .branch w, Or.inl rfl, Or.inr ⟨w, rfl⟩, ?_⟩
        simp [gap, dist, hw, Ne.symm hwne]
      · refine ⟨.root, .branch u', Or.inl rfl, Or.inr ⟨u', rfl⟩, ?_⟩
        simp [gap, dist, hu', hu]
  | sink e =>
    cases y with
    | root =>
      obtain ⟨v, hv⟩ := hEndpoint e
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist, hv]
    | branch v =>
      obtain ⟨u', hu'⟩ := hEndpoint e
      obtain ⟨w, hwne, hw⟩ := hSecond e u' hu'
      by_cases hv : v = u'
      · subst v
        refine ⟨.root, .branch w, Or.inl rfl, Or.inr ⟨w, rfl⟩, ?_⟩
        simp [gap, dist, hw, Ne.symm hwne]
      · refine ⟨.root, .branch u', Or.inl rfl, Or.inr ⟨u', rfl⟩, ?_⟩
        simp [gap, dist, hu', hv]
    | sink f =>
      have hef : e ≠ f := by intro h; apply hxy; cases h; rfl
      obtain ⟨v, hv, hfv⟩ := hDistinctEdges e f hef
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist, hv, hfv]

def sinkGateMarks (e0 : E) (x : V) (z : Vertex V E) : Prop :=
  z = .root ∨ z = .sink e0 ∨ ∃ v, v ≠ x ∧ z = .branch v

def DoublyResolvesOn (marks : Vertex V E → Prop)
    (inc : E → V → Bool) (share : E → E → Bool)
    (a b : Vertex V E) : Prop :=
  ∃ z w, marks z ∧ marks w ∧
    (gap inc share a b z ≠ gap inc share a b w ∨
     gap inc share b a z ≠ gap inc share b a w)

theorem drsOn_symm (marks : Vertex V E → Prop) (inc : E → V → Bool)
    (share : E → E → Bool) (a b : Vertex V E)
    (h : DoublyResolvesOn marks inc share a b) :
    DoublyResolvesOn marks inc share b a := by
  rcases h with ⟨z, w, hz, hw, hzw⟩
  refine ⟨z, w, hz, hw, ?_⟩
  exact hzw.elim Or.inr Or.inl

theorem cone_subdivision_sink_gate_tree
    (inc : E → V → Bool) (share : E → E → Bool)
    (e0 : E) (x : V)
    (hGate : inc e0 x = true)
    (hEndpoint : ∀ e, ∃ v, inc e v = true)
    (hSecond : ∀ e v, inc e v = true → ∃ w, w ≠ v ∧ inc e w = true)
    (hIntersect : ∀ f, f ≠ e0 → inc f x = true →
      ∀ u, inc f u = true → u ≠ x → inc e0 u = false)
    (hShare : ∀ f, f ≠ e0 → inc f x = true → share f e0 = true)
    (hDiffAway : ∀ e f, e ≠ f →
      ∃ v, v ≠ x ∧ ((inc e v = true ∧ inc f v = false) ∨
                     (inc e v = false ∧ inc f v = true))) :
    ∀ a b : Vertex V E, a ≠ b →
      DoublyResolvesOn (sinkGateMarks e0 x) inc share a b := by
  have rootBranch (v : V) :
      DoublyResolvesOn (sinkGateMarks e0 x) inc share .root (.branch v) := by
    by_cases hv : v = x
    · subst v
      refine ⟨.root, .sink e0, Or.inl rfl, Or.inr (Or.inl rfl), Or.inl ?_⟩
      simp [gap, dist, hGate]
    · refine ⟨.root, .branch v, Or.inl rfl, Or.inr (Or.inr ⟨v, hv, rfl⟩), Or.inl ?_⟩
      simp [gap, dist]
  have rootSink (f : E) :
      DoublyResolvesOn (sinkGateMarks e0 x) inc share .root (.sink f) := by
    by_cases hf : f = e0
    · subst f
      refine ⟨.root, .sink e0, Or.inl rfl, Or.inr (Or.inl rfl), Or.inl ?_⟩
      simp [gap, dist]
    · obtain ⟨v, hv⟩ := hEndpoint f
      by_cases hvx : v = x
      · subst v
        obtain ⟨w, hwne, hw⟩ := hSecond f x hv
        refine ⟨.root, .branch w, Or.inl rfl, Or.inr (Or.inr ⟨w, hwne, rfl⟩), Or.inl ?_⟩
        simp [gap, dist, hw]
      · refine ⟨.root, .branch v, Or.inl rfl, Or.inr (Or.inr ⟨v, hvx, rfl⟩), Or.inl ?_⟩
        simp [gap, dist, hv]
  have branchBranch (u v : V) (huv : u ≠ v) :
      DoublyResolvesOn (sinkGateMarks e0 x) inc share (.branch u) (.branch v) := by
    by_cases hu : u = x
    · subst u
      have hv : v ≠ x := by intro h; apply huv; exact h.symm
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr (Or.inr ⟨v, hv, rfl⟩), Or.inl ?_⟩
      simp [gap, dist, Ne.symm hv]
    · refine ⟨.root, .branch u, Or.inl rfl, Or.inr (Or.inr ⟨u, hu, rfl⟩), Or.inl ?_⟩
      simp [gap, dist, Ne.symm huv]
  have branchSink (u : V) (f : E) :
      DoublyResolvesOn (sinkGateMarks e0 x) inc share (.branch u) (.sink f) := by
    by_cases hf : f = e0
    · subst f
      refine ⟨.root, .sink e0, Or.inl rfl, Or.inr (Or.inl rfl), Or.inl ?_⟩
      cases h : inc e0 u <;> simp [gap, dist, h]
    · by_cases hux : u = x
      · subst u
        obtain ⟨v, hv⟩ := hEndpoint f
        by_cases hvx : v = x
        · subst v
          obtain ⟨w, hwne, hw⟩ := hSecond f x hv
          refine ⟨.root, .branch w, Or.inl rfl, Or.inr (Or.inr ⟨w, hwne, rfl⟩), Or.inl ?_⟩
          simp [gap, dist, hw, Ne.symm hwne]
        · refine ⟨.root, .branch v, Or.inl rfl, Or.inr (Or.inr ⟨v, hvx, rfl⟩), Or.inl ?_⟩
          simp [gap, dist, hv, Ne.symm hvx]
      · by_cases huf : inc f u = true
        · by_cases hfx : inc f x = true
          · have hnot : inc e0 u = false := hIntersect f hf hfx u huf hux
            refine ⟨.root, .sink e0, Or.inl rfl, Or.inr (Or.inl rfl), Or.inl ?_⟩
            have hs : share f e0 = true := hShare f hf hfx
            simp [gap, dist, hf, hnot, hs]
          · obtain ⟨w, hwne, hw⟩ := hSecond f u huf
            have hwx : w ≠ x := by intro h; subst w; exact hfx hw
            refine ⟨.root, .branch w, Or.inl rfl, Or.inr (Or.inr ⟨w, hwx, rfl⟩), Or.inl ?_⟩
            simp [gap, dist, hw, Ne.symm hwne]
        · obtain ⟨v, hv⟩ := hEndpoint f
          by_cases hvx : v = x
          · subst v
            obtain ⟨w, hwne, hw⟩ := hSecond f x hv
            have hwu : w ≠ u := by intro h; subst w; exact huf hw
            refine ⟨.root, .branch w, Or.inl rfl, Or.inr (Or.inr ⟨w, hwne, rfl⟩), Or.inl ?_⟩
            simp [gap, dist, hw, Ne.symm hwu]
          · have hvu : v ≠ u := by intro h; subst v; exact huf hv
            refine ⟨.root, .branch v, Or.inl rfl, Or.inr (Or.inr ⟨v, hvx, rfl⟩), Or.inl ?_⟩
            simp [gap, dist, hv, Ne.symm hvu]
  have sinkSink (e f : E) (hef : e ≠ f) :
      DoublyResolvesOn (sinkGateMarks e0 x) inc share (.sink e) (.sink f) := by
    by_cases he : e = e0
    · subst e
      refine ⟨.root, .sink e0, Or.inl rfl, Or.inr (Or.inl rfl), Or.inl ?_⟩
      cases hs : share f e0 <;> simp [gap, dist, Ne.symm hef, hs]
    · by_cases hf : f = e0
      · subst f
        refine ⟨.root, .sink e0, Or.inl rfl, Or.inr (Or.inl rfl), Or.inl ?_⟩
        cases hs : share e e0 <;> simp [gap, dist, he, hs]
      · obtain ⟨v, hvx, hdiff⟩ := hDiffAway e f hef
        refine ⟨.root, .branch v, Or.inl rfl, Or.inr (Or.inr ⟨v, hvx, rfl⟩), Or.inl ?_⟩
        rcases hdiff with ⟨hev, hfv⟩ | ⟨hev, hfv⟩ <;> simp [gap, dist, hev, hfv]
  intro a b hab
  cases a with
  | root =>
    cases b with
    | root => exact False.elim (hab rfl)
    | branch v => exact rootBranch v
    | sink f => exact rootSink f
  | branch u =>
    cases b with
    | root => exact drsOn_symm _ _ _ _ _ (rootBranch u)
    | branch v => exact branchBranch u v (by intro h; apply hab; cases h; rfl)
    | sink f => exact branchSink u f
  | sink e =>
    cases b with
    | root => exact drsOn_symm _ _ _ _ _ (rootSink e)
    | branch v => exact drsOn_symm _ _ _ _ _ (branchSink v e)
    | sink f => exact sinkSink e f (by intro h; apply hab; cases h; rfl)

end ConeTreeDRS

#print axioms ConeTreeDRS.cone_subdivision_sink_gate_tree
