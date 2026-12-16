import Std

namespace CliqueSupport35

/-- Hall deficiency is impossible for a duplicate-free list of chosen labels
    lying in the candidate union. The union need not itself be duplicate-free. -/
theorem hall_bound {α : Type} (chosen candidates : List α)
    (inj : chosen.Nodup) (valid : chosen ⊆ candidates) :
    chosen.length ≤ candidates.length :=
  inj.length_le_of_subset valid

/-- A tight Hall set consumes the entire candidate union: another distinct
    chosen label cannot belong to it. -/
theorem tight_excludes {α : Type} (chosen candidates : List α) (outside : α)
    (inj : chosen.Nodup) (valid : chosen ⊆ candidates)
    (distinct : outside ∉ chosen) (tight : chosen.length = candidates.length) :
    outside ∉ candidates := by
  intro h
  have sub : outside :: chosen ⊆ candidates := by
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact h
    · exact valid ha
  have nd : (outside :: chosen).Nodup := List.nodup_cons.mpr ⟨distinct, inj⟩
  have le := nd.length_le_of_subset sub
  simp only [List.length_cons] at le
  omega

/-- All simultaneous tight-set exclusions preserve the outside label. -/
theorem simultaneous_tight {α : Type} (outside : α)
    (sets : List (List α × List α))
    (valid : ∀ p ∈ sets, p.1.Nodup ∧ p.1 ⊆ p.2 ∧
      outside ∉ p.1 ∧ p.1.length = p.2.length) :
    ∀ p ∈ sets, outside ∉ p.2 := by
  intro p hp
  obtain ⟨a,b,c,d⟩ := valid p hp
  exact tight_excludes p.1 p.2 outside a b c d

/-- For an actual global colouring, a local word agrees with every selected
    shared-view colour. Reordering and selecting fewer shared views is harmless. -/
theorem conditioned_word {View Word Color : Type}
    (global : View → Color) (word : Word) (read : Word → View → Color)
    (selected : List View) (domain : View → List Color)
    (consistent : ∀ v ∈ selected, read word v = global v)
    (inDomain : ∀ v ∈ selected, global v ∈ domain v) :
    ∃ choice : View → Color,
      (∀ v ∈ selected, choice v ∈ domain v) ∧
      (∀ v ∈ selected, read word v = choice v) :=
  ⟨global, inDomain, consistent⟩

/-- Unioning supported words over conditional cases preserves a valid word if
    its actual condition survives. -/
theorem union_support {Case Word : Type} (cases : List Case)
    (support : Case → List Word) (word : Word) (actual : Case)
    (ha : actual ∈ cases) (hw : word ∈ support actual) :
    word ∈ cases.flatMap support := by
  exact List.mem_flatMap.mpr ⟨actual, ha, hw⟩

/-- Enumerating every possible branch is exhaustive. A contradiction at all
    branches implies contradiction at the parent, with no numerical heuristic. -/
theorem exhaustive_branch {Solution Value : Type}
    (feasible : Solution → Prop) (key : Solution → Value) (domain : List Value)
    (coverage : ∀ s, feasible s → key s ∈ domain)
    (excluded : ∀ a ∈ domain, ∀ s, feasible s → key s ≠ a) :
    ∀ s, ¬feasible s := by
  intro s hs
  exact excluded (key s) (coverage s hs) s hs rfl

/-- The two-coordinate radix encoding is injective on the range used by all
    four- and six-seat short trades (each coordinate is at most 30). -/
theorem radix32 (a b c d : Nat) (hb : b < 32) (hd : d < 32)
    (h : 32*a+b = 32*c+d) : a = c ∧ b = d := by omega

/-- Each individual five-slip word has one of the 21 possible histogram types. -/
def histograms : List (Nat × Nat × Nat) :=
  (List.range 6).flatMap fun a => (List.range (6-a)).map fun b => (a,b,5-a-b)

theorem hist_count : histograms.length = 21 := by decide

theorem hist_distinct : histograms.Nodup := by decide

theorem hist_complete (a b c : Nat) (h : a+b+c = 5) :
    (a,b,c) ∈ histograms := by
  unfold histograms
  apply List.mem_flatMap.mpr
  refine ⟨a, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_map.mpr
  refine ⟨b, List.mem_range.mpr (by omega), ?_⟩
  congr 2 <;> omega

end CliqueSupport35
