import AnchoredInterleave

set_option warningAsError true
namespace DualServerA1

def Dominates {n : Nat} (G : Graph n) (P : Fin n → Prop) : Prop :=
  ∀ v, ¬ P v → ∃ w, P w ∧ G.edge v w = true

def PairCommon {n : Nat} (G : Graph n) (u v z : Fin n) : Prop :=
  G.edge u z = true ∧ G.edge v z = true

/-- The domination lower bound in the complement is used through its
triple-common-neighbor consequence. This theorem checks the resulting
literal domination statement, including the reference vertices. -/
theorem pair_common_dominates {n : Nat} (G : Graph n) (u v : Fin n)
    (huv : u ≠ v)
    (hp : ∃ z, PairCommon G u v z)
    (ht : ∀ a b c, a ≠ b → a ≠ c → b ≠ c →
      ∃ z, G.edge a z = true ∧ G.edge b z = true ∧ G.edge c z = true) :
    Dominates G (PairCommon G u v) := by
  intro x _
  by_cases hx : x = u
  · subst x
    obtain ⟨z, hz⟩ := hp
    exact ⟨z, hz, hz.1⟩
  by_cases hy : x = v
  · subst x
    obtain ⟨z, hz⟩ := hp
    exact ⟨z, hz, hz.2⟩
  obtain ⟨z, hz1, hz2, hz3⟩ := ht u v x huv (Ne.symm hx) (Ne.symm hy)
  exact ⟨z, ⟨hz1, hz2⟩, hz3⟩

/-- A common-neighborhood of a disjoint-trace pair is disjoint from the
reference set itself. -/
theorem disjoint_trace_common {n : Nat} (G : Graph n) (T : Fin n → Prop)
    (u v : Fin n) (h : ¬ ∃ z, T z ∧ PairCommon G u v z) :
    ∀ z, PairCommon G u v z → ¬ T z := by
  intro z hz hT
  exact h ⟨z, hT, hz⟩

noncomputable def colourSets {n : Nat} (P Q : Fin n → Prop) (v : Fin n) : Colour := by
  classical
  exact if P v then .red else if Q v then .blue else .white

/-- Two disjoint nonempty ordinary dominating sets are a dual-server
solution, with the original nonempty classes and no independence constraint. -/
theorem two_dominating_sets {n : Nat} (G : Graph n) (P Q : Fin n → Prop)
    (hP : Dominates G P) (hQ : Dominates G Q)
    (hp : ∃ v, P v) (hq : ∃ v, Q v)
    (hd : ∀ v, Q v → ¬ P v) : Feasible G (colourSets P Q) := by
  classical
  obtain ⟨r, hr⟩ := hp
  obtain ⟨b, hb⟩ := hq
  refine ⟨⟨r, by simp [colourSets, hr]⟩, ⟨b, by simp [colourSets, hd b hb, hb]⟩, ?_⟩
  intro x hx
  have hnP : ¬ P x := by
    intro h
    simp [colourSets, h] at hx
  have hnQ : ¬ Q x := by
    intro h
    simp [colourSets, hnP, h] at hx
  obtain ⟨u, hu, eu⟩ := hP x hnP
  obtain ⟨v, hv, ev⟩ := hQ x hnQ
  exact ⟨⟨u, eu, by simp [colourSets, hu]⟩,
    ⟨v, ev, by simp [colourSets, hd v hv, hv]⟩⟩

/-- Full qualitative disjoint-reference construction. The quantitative
cost is the sum of the cardinalities of the two common neighborhoods. -/
theorem disjoint_reference_colouring {n : Nat} (G : Graph n)
    (u v x y : Fin n) (huv : u ≠ v) (hxy : x ≠ y)
    (hp : ∃ z, PairCommon G u v z) (hq : ∃ z, PairCommon G x y z)
    (ht : ∀ a b c, a ≠ b → a ≠ c → b ≠ c →
      ∃ z, G.edge a z = true ∧ G.edge b z = true ∧ G.edge c z = true)
    (hd : ¬ ∃ z, PairCommon G u v z ∧ PairCommon G x y z) :
    Feasible G (colourSets (PairCommon G u v) (PairCommon G x y)) := by
  exact two_dominating_sets G _ _ (pair_common_dominates G u v huv hp ht)
    (pair_common_dominates G x y hxy hq ht) hp hq
    (disjoint_trace_common G _ x y hd)

/-- Repairing a red deficit using the entire outside neighborhood of a
reference is valid if all original whites already see blue and every
other red-deficient vertex has a common neighbor outside the initial
colored set. No blue witness is overwritten. -/
noncomputable def repairRed {n : Nat} (G : Graph n) (c : Fin n → Colour)
    (u v : Fin n) : Colour :=
  if c v = .white ∧ G.edge u v = true then .red else c v

theorem one_colour_repair {n : Nat} (G : Graph n) (c : Fin n → Colour) (u : Fin n)
    (hr : ∃ v, c v = .red) (hb : ∃ v, c v = .blue)
    (hblue : ∀ v, c v = .white → HasColour G c v .blue)
    (hself : ∃ w, c w = .white ∧ G.edge u w = true)
    (hcommon : ∀ v, c v = .white → v ≠ u → ¬ HasColour G c v .red →
      ∃ w, c w = .white ∧ G.edge u w = true ∧ G.edge v w = true) :
    Feasible G (repairRed G c u) := by
  classical
  have keep : ∀ v, c v ≠ .white → repairRed G c u v = c v := by
    intro v h
    simp [repairRed, h]
  obtain ⟨r, hcr⟩ := hr
  obtain ⟨b, hcb⟩ := hb
  refine ⟨⟨r, keep r (by simp [hcr]) ▸ hcr⟩, ⟨b, keep b (by simp [hcb]) ▸ hcb⟩, ?_⟩
  intro v hv
  have hv0 : c v = .white := by
    apply Classical.byContradiction
    intro h
    rw [keep v h] at hv
    exact h hv
  obtain ⟨w, hw, hcw⟩ := hblue v hv0
  refine ⟨?_, ⟨w, hw, (keep w (by simp [hcw])).trans hcw⟩⟩
  by_cases hvred : HasColour G c v .red
  · obtain ⟨z, hz, hcz⟩ := hvred
    exact ⟨z, hz, (keep z (by simp [hcz])).trans hcz⟩
  by_cases h : v = u
  · subst v
    obtain ⟨z, hcz, huz⟩ := hself
    exact ⟨z, huz, by simp [repairRed, hcz, huz]⟩
  · obtain ⟨z, hcz, huz, hvz⟩ := hcommon v hv0 h hvred
    exact ⟨z, hvz, by simp [repairRed, hcz, huz]⟩

/-- The selected support in the singleton-common-neighborhood contradiction
is contained in the five displayed vertices. -/
noncomputable def fiveColour {n : Nat} (u x v y z w : Fin n) : Colour :=
  if w = u ∨ w = x then .red else
    if w = v ∨ w = y ∨ w = z then .blue else .white

theorem five_support {n : Nat} (u x v y z w : Fin n) :
    fiveColour u x v y z w ≠ .white ↔ w = u ∨ w = x ∨ w = v ∨ w = y ∨ w = z := by
  classical
  by_cases h : w = u ∨ w = x
  · rcases h with h | h
    · simp [fiveColour, h]
    · simp [fiveColour, h]
  · by_cases j : w = v ∨ w = y ∨ w = z
    · simp [fiveColour, h, j]
    · simp [fiveColour, h, j]

/-- Two disjoint reference pairs having the same unique common neighbor
produce a complement solution on at most five vertices. -/
theorem singleton_pair_contradiction {n : Nat} (G : Graph n)
    (u x v y z : Fin n)
    (hvu : v ≠ u) (hvx : v ≠ x) (hyu : y ≠ u) (hyx : y ≠ x)
    (hc1 : ∀ w, PairCommon G u x w ↔ w = z)
    (hc2 : ∀ w, PairCommon G v y w ↔ w = z) :
    Feasible G.compl (fiveColour u x v y z) := by
  classical
  have hz1 := (hc1 z).2 rfl
  have hzu : z ≠ u := by
    intro h
    subst z
    simp [PairCommon, G.loopless] at hz1
  have hzx : z ≠ x := by
    intro h
    subst z
    simp [PairCommon, G.loopless] at hz1
  let P : Fin n → Prop := fun w => w = u ∨ w = x
  let Q : Fin n → Prop := fun w => w = v ∨ w = y
  apply complement_repair G P Q (fiveColour u x v y z) u v
  · exact Or.inl rfl
  · exact Or.inl rfl
  · intro w hw
    change w = u ∨ w = x at hw
    simp [fiveColour, hw]
  · intro w hw
    rcases hw with rfl | rfl
    · simp [fiveColour, hvu, hvx]
    · simp [fiveColour, hyu, hyx]
  · intro w hw
    have hwz : w = z := by
      rcases hw with hp | hq
      · exact (hc1 w).1 ⟨by rw [G.symmetric]; exact hp u (Or.inl rfl),
          by rw [G.symmetric]; exact hp x (Or.inr rfl)⟩
      · exact (hc2 w).1 ⟨by rw [G.symmetric]; exact hq v (Or.inl rfl),
          by rw [G.symmetric]; exact hq y (Or.inr rfl)⟩
    subst w
    simp [fiveColour, hzu, hzx]

#print axioms pair_common_dominates
#print axioms disjoint_trace_common
#print axioms two_dominating_sets
#print axioms disjoint_reference_colouring
#print axioms one_colour_repair
#print axioms five_support
#print axioms singleton_pair_contradiction
end DualServerA1
