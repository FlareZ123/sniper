import Std
namespace TraceCut6

/-- A trace is wholly of color b. -/
def Whole {V L : Type} (trace : V → L → Prop) (cut : L → Bool) (v : V) (b : Bool) : Prop :=
  ∀ a, trace v a → cut a = b

/-- A star is obstructed if it has leaves forced to opposite colors. -/
def Forced {V C L : Type} (owner : V → C) (trace : V → L → Prop) (cut : L → Bool) : Prop :=
  ∃ (i : C) (v w : V), owner v = i ∧ owner w = i ∧
    Whole trace cut v true ∧ Whole trace cut w false

/-- A transversal chooses a trace label of each leaf, with every label in a
star on the same side of the cut. This gives a disconnected transversal
whenever the cut has both colors, independent of edge counts. -/
def Aligned {V C L : Type} (owner : V → C) (trace : V → L → Prop) (cut : L → Bool) : Prop :=
  ∃ (side : C → Bool) (choice : V → L), ∀ v, trace v (choice v) ∧ cut (choice v) = side (owner v)

/-- Exact cut obstruction, not just a sufficient condition. -/
theorem notForced_iff_aligned {V C L : Type} (owner : V → C) (trace : V → L → Prop)
    (cut : L → Bool) :
    ¬ Forced owner trace cut ↔ Aligned owner trace cut := by
  classical
  constructor
  · intro hn
    let side : C → Bool := fun i => if ∃ v, owner v = i ∧ Whole trace cut v true then true else false
    have ex : ∀ v, ∃ a, trace v a ∧ cut a = side (owner v) := by
      intro v
      by_cases h : ∃ w, owner w = owner v ∧ Whole trace cut w true
      · have hs : side (owner v) = true := by simp [side, h]
        rw [hs]
        apply Classical.byContradiction
        intro he
        have hf : Whole trace cut v false := by
          intro a ha
          cases hca : cut a with
          | false => rfl
          | true => exact False.elim (he ⟨a, ha, hca⟩)
        obtain ⟨w, hw, hwt⟩ := h
        exact hn ⟨owner v, w, v, hw, rfl, hwt, hf⟩
      · have hs : side (owner v) = false := by simp [side, h]
        rw [hs]
        apply Classical.byContradiction
        intro he
        have ht : Whole trace cut v true := by
          intro a ha
          cases hca : cut a with
          | false => exact False.elim (he ⟨a, ha, hca⟩)
          | true => rfl
        exact h ⟨v, rfl, ht⟩
    exact ⟨side, fun v => Classical.choose (ex v), fun v => Classical.choose_spec (ex v)⟩
  · intro ⟨side, choice, h⟩ ⟨i, v, w, hv, hw, hr, hb⟩
    have ht : side i = true := by simpa [hv, hr _ (h v).1] using (h v).2.symm
    have hf : side i = false := by simpa [hw, hb _ (h w).1] using (h w).2.symm
    rw [ht] at hf
    contradiction

/-- If every nonconstant cut is obstructed, the singleton cut forces a leaf
whose trace contains precisely the chosen label. -/
theorem singleton_trace {V C L : Type} (owner : V → C) (trace : V → L → Prop)
    (nonempty : ∀ v, ∃ a, trace v a)
    (allcuts : ∀ cut : L → Bool, (∃ a, cut a = true) → (∃ a, cut a = false) → Forced owner trace cut)
    (a b : L) (hne : a ≠ b) : ∃ v, trace v a ∧ ∀ x, trace v x → x = a := by
  classical
  let cut : L → Bool := fun x => if x = a then true else false
  have ha : cut a = true := by simp [cut]
  have hb : cut b = false := by simp [cut, Ne.symm hne]
  obtain ⟨i, v, w, hv, hw, hr, hf⟩ := allcuts cut ⟨a, ha⟩ ⟨b, hb⟩
  have only : ∀ x, trace v x → x = a := by
    intro x hx
    have h := hr x hx
    apply Classical.byContradiction
    intro hn
    have h' : cut x = false := by simp [cut, hn]
    rw [h'] at h
    contradiction
  obtain ⟨x, hx⟩ := nonempty v
  exact ⟨v, only x hx ▸ hx, only⟩

/-- Explicit selected-color repair. Labels and centers are selected;
all leaves, and the distinguished vertex u (which sees all labels), are white. -/
inductive Vertex (C L V : Type) where
  | center : C → Vertex C L V
  | label : L → Vertex C L V
  | leaf : V → Vertex C L V
  | u : Vertex C L V

def coloring {V C L : Type} (cut : L → Bool) (side : C → Bool) : Vertex C L V → Option Bool
  | .center i => some (!(side i))
  | .label a => some (cut a)
  | .leaf _ => none
  | .u => none

def Valid {V C L : Type} (adj : Vertex C L V → Vertex C L V → Prop)
    (col : Vertex C L V → Option Bool) : Prop :=
  (∃ x, col x = some true) ∧ (∃ x, col x = some false) ∧
    ∀ x, col x = none → (∃ y, adj x y ∧ col y = some true) ∧ (∃ y, adj x y ∧ col y = some false)

theorem aligned_repair {V C L : Type} (owner : V → C) (trace : V → L → Prop)
    (adj : Vertex C L V → Vertex C L V → Prop)
    (starEdge : ∀ v, adj (.leaf v) (.center (owner v)))
    (traceEdge : ∀ v a, trace v a → adj (.leaf v) (.label a))
    (uEdge : ∀ a, adj .u (.label a))
    (cut : L → Bool) (ht : ∃ a, cut a = true) (hf : ∃ a, cut a = false)
    (h : Aligned owner trace cut) : ∃ side, Valid adj (coloring cut side) := by
  obtain ⟨side, choice, hchoice⟩ := h
  obtain ⟨r, hr⟩ := ht
  obtain ⟨b, hb⟩ := hf
  refine ⟨side, ⟨.label r, hr ▸ rfl⟩, ⟨.label b, hb ▸ rfl⟩, ?_⟩
  intro x hx
  cases x with
  | center i => simp [coloring] at hx
  | label a => simp [coloring] at hx
  | u => exact ⟨⟨.label r, uEdge r, by simp [coloring, hr]⟩, ⟨.label b, uEdge b, by simp [coloring, hb]⟩⟩
  | leaf v =>
    have he := (hchoice v).2
    have htr := traceEdge v (choice v) (hchoice v).1
    cases hs : side (owner v) with
    | false => exact ⟨⟨.center (owner v), starEdge v, by simp [coloring, hs]⟩, ⟨.label (choice v), htr, by simp [coloring, he, hs]⟩⟩
    | true => exact ⟨⟨.label (choice v), htr, by simp [coloring, he, hs]⟩, ⟨.center (owner v), starEdge v, by simp [coloring, hs]⟩⟩

/-- A hypothetical obstruction to all T+center colorings forces every cut. -/
theorem obstruction_forces_cut {V C L : Type} (owner : V → C) (trace : V → L → Prop)
    (adj : Vertex C L V → Vertex C L V → Prop)
    (starEdge : ∀ v, adj (.leaf v) (.center (owner v)))
    (traceEdge : ∀ v a, trace v a → adj (.leaf v) (.label a))
    (uEdge : ∀ a, adj .u (.label a))
    (hbad : ∀ cut side, ¬ Valid adj (coloring cut side))
    (cut : L → Bool) (ht : ∃ a, cut a = true) (hf : ∃ a, cut a = false) : Forced owner trace cut := by
  classical
  apply Classical.byContradiction
  intro hn
  have h := (notForced_iff_aligned owner trace cut).1 hn
  obtain ⟨side, hs⟩ := aligned_repair owner trace adj starEdge traceEdge uEdge cut ht hf h
  exact hbad cut side hs

/-- General failure disjunction underlying each CEGAR witness. Nonempty
selected red and blue classes are premises, not additional conclusion. -/
theorem notValid_iff_miss {V C L : Type} (adj : Vertex C L V → Vertex C L V → Prop)
    (col : Vertex C L V → Option Bool)
    (hr : ∃ x, col x = some true) (hb : ∃ x, col x = some false) :
    ¬ Valid adj col ↔ ∃ x, col x = none ∧ (∃ b : Bool, ∀ y, col y = some b → ¬ adj x y) := by
  classical
  constructor
  · intro hn
    apply Classical.byContradiction
    intro hx
    apply hn
    refine ⟨hr, hb, ?_⟩
    intro x hwhite
    have ex : ∀ b : Bool, ∃ y, adj x y ∧ col y = some b := by
      intro b
      apply Classical.byContradiction
      intro hy
      apply hx
      exact ⟨x, hwhite, b, fun y hc ha => hy ⟨y, ha, hc⟩⟩
    exact ⟨ex true, ex false⟩
  · intro ⟨x, hx, b, hm⟩ ⟨_, _, h⟩
    cases b with
    | true =>
      obtain ⟨y, ha, hc⟩ := (h x hx).1
      exact hm y hc ha
    | false =>
      obtain ⟨y, ha, hc⟩ := (h x hx).2
      exact hm y hc ha

/-- With every label selected true, the distinguished vertex u and
an ordinary dominating set selected false, every white vertex sees both. -/
def monoColor {C L V : Type} : Vertex C L V → Option Bool
  | .center _ => some false
  | .label _ => some true
  | .leaf _ => none
  | .u => some false

theorem mono_repair {C L V : Type} (adj : Vertex C L V → Vertex C L V → Prop)
    (label : L) (traces : ∀ v, ∃ a, adj (.leaf v) (.label a))
    (dom : ∀ v, ∃ i, adj (.leaf v) (.center i)) : Valid adj monoColor := by
  refine ⟨⟨.label label, rfl⟩, ⟨.u, rfl⟩, ?_⟩
  intro x hx
  cases x with
  | center i => simp [monoColor] at hx
  | label a => simp [monoColor] at hx
  | u => simp [monoColor] at hx
  | leaf v =>
    obtain ⟨a, ha⟩ := traces v
    obtain ⟨i, hi⟩ := dom v
    exact ⟨⟨.label a, ha, rfl⟩, ⟨.center i, hi, rfl⟩⟩

#print axioms notForced_iff_aligned
#print axioms singleton_trace
#print axioms aligned_repair
#print axioms obstruction_forces_cut
#print axioms notValid_iff_miss
#print axioms mono_repair
end TraceCut6
