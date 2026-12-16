import ZeroBulkCore
namespace ZeroBulk
/- The finite graph assertion. The native computation is deliberately exposed as a
separate theorem, so the trusted reduction and the finite-computation trust are explicit. -/
set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem graph48_valid : valid (graph 48) = true := by native_decide

/-- Classification of all two-sided zero-free rows surviving 48 simultaneous
cyclic-local doublings: one of the listed spatial words, up to rotation. -/
theorem classification (w : Int → Nat)
    (h1 : ∀ j, 1 ≤ w j ∧ w j ≤ 9)
    (h2 : ∀ u ≤ 48, ∀ j, digit w u j ≠ 0) :
    ∃ a ∈ rotations, 0 < a.length ∧
      (∀ j : Int, w (j+(a.length : Int)) = w j) ∧
      (∀ i : Nat, i < a.length → a[i]? = some (w (i : Int))) := by
  have hp := path_in_graph w 48 h1 h2
  obtain ⟨a, ha, hpos, hret, hspell⟩ := (valid_at graph48_valid (hp 0)).2.2
  refine ⟨a, ha, hpos, ?_, ?_⟩
  · rw [walk_at w 48 (graph 48) graph48_valid hp] at hret
    simp only [Int.zero_add] at hret
    intro j
    exact congrArg Edge.initial (period_all w 48 (graph 48) graph48_valid hp hret j)
  · intro i hi
    rw [← hspell]
    unfold spelled
    rw [List.getElem?_map, List.getElem?_range]
    · simp only [Option.map_some, Option.some.injEq]
      rw [walk_at w 48 (graph 48) graph48_valid hp]
      simp [edgeAt]
    · exact hi

#print axioms path_in_graph
#print axioms classification
end ZeroBulk
