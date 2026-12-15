import Std

namespace RadiusTwoSubcubic23

/-- Cardinality core of a radius-capped outgoing elimination step. If all
new neighbors are a single possible successor, and only vertices that lost
the eliminated vertex can acquire it, the number of distinct neighbors
cannot increase. -/
theorem replace_one_no_increase {α : Type} [BEq α] [LawfulBEq α]
    (before after : List α) (v w : α) (hn : after.Nodup)
    (h : ∀ a ∈ after, (a ∈ before ∧ a ≠ v) ∨ (v ∈ before ∧ a = w)) :
    after.length ≤ before.length := by
  by_cases hv : v ∈ before
  · have hs : after ⊆ w :: before.erase v := by
      intro a ha
      rcases h a ha with ⟨hb, hne⟩ | ⟨_, heq⟩
      · exact List.mem_cons.mpr (Or.inr (List.mem_erase_of_ne hne |>.mpr hb))
      · exact List.mem_cons.mpr (Or.inl heq)
    have hl := hn.length_le_of_subset hs
    rw [List.length_cons, List.length_erase_of_mem hv] at hl
    have hb : 0 < before.length := List.length_pos_of_mem hv
    omega
  · apply hn.length_le_of_subset
    intro a ha
    rcases h a ha with ⟨hb, _⟩ | ⟨hb, _⟩
    · exact hb
    · exact (hv hb).elim

/-- For a subcubic radius-two root-star model, every incidence-count
inequality is forced to equality. The graph-theoretic interpretation of
these inequalities is established in the manuscript. -/
theorem star_count_rigidity (b x e c : Nat)
    (hneed : 2*b + x ≤ e+c)
    (hroot : 2*e+c ≤ 3*b)
    (hleaf : c ≤ 3*x) :
    x = b ∧ e = 0 ∧ c = 3*b ∧ 2*e+c = 3*b ∧ c = 3*x := by
  omega

/-- The only possible overload is a single +1 at a minority neighbor,
and one fresh adjacency is lost at the second step without replacement. -/
theorem two_step_repair (d afterFirst afterSecond : Nat)
    (hd : d ≤ 3) (h1 : afterFirst ≤ d+1)
    (h2 : afterSecond+1 ≤ afterFirst) : afterSecond ≤ 3 := by
  omega

/-- Counting core for the induced-subgraph original outdegree argument. -/
theorem subcubic_outdegree_one (n m : Nat) (hn : 0 < n)
    (hdegree : 2*m ≤ 3*n) : ¬ (2*n ≤ m) := by
  omega

#print axioms replace_one_no_increase
#print axioms star_count_rigidity
#print axioms two_step_repair
#print axioms subcubic_outdegree_one

end RadiusTwoSubcubic23
