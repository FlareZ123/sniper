import ConeTreeDRS23

namespace ConeTreeDRS

variable {V E : Type} [DecidableEq V] [DecidableEq E]

theorem diffAway_of_linear_intersections
    (inc : E → V → Bool)
    (hDistinctEdges : ∀ e f, e ≠ f → ∃ v, inc e v = true ∧ inc f v = false)
    (hEndpoint : ∀ e, ∃ v, inc e v = true)
    (hSecond : ∀ e v, inc e v = true → ∃ w, w ≠ v ∧ inc e w = true)
    (hIntersect : ∀ e f, e ≠ f →
      ∀ u v, inc e u = true → inc f u = true →
             inc e v = true → inc f v = true → u = v) :
    ∀ e f, e ≠ f → ∀ x,
      ∃ v, v ≠ x ∧ ((inc e v = true ∧ inc f v = false) ∨
                     (inc e v = false ∧ inc f v = true)) := by
  intro e f hef x
  obtain ⟨v, hev, hvf⟩ := hDistinctEdges e f hef
  by_cases hvx : v = x
  · subst v
    obtain ⟨u, hu⟩ := hEndpoint f
    have hux : u ≠ x := by intro h; subst u; exact hvf hu
    obtain ⟨w, hwu, hw⟩ := hSecond f u hu
    have hwx : w ≠ x := by intro h; subst w; exact hvf hw
    by_cases heu : inc e u = true
    · by_cases hew : inc e w = true
      · have hEq := hIntersect e f hef u w heu hu hew hw
        exact False.elim (hwu hEq.symm)
      · exact ⟨w, hwx, Or.inr ⟨by cases h : inc e w <;> simp_all, hw⟩⟩
    · exact ⟨u, hux, Or.inr ⟨by cases h : inc e u <;> simp_all, hu⟩⟩
  · exact ⟨v, hvx, Or.inl ⟨hev, hvf⟩⟩

theorem cone_subdivision_sink_gate_linear_of_linear
    (inc : E → V → Bool) (share : E → E → Bool)
    (e0 : E) (x : V)
    (hGate : inc e0 x = true)
    (hDistinctEdges : ∀ e f, e ≠ f → ∃ v, inc e v = true ∧ inc f v = false)
    (hEndpoint : ∀ e, ∃ v, inc e v = true)
    (hSecond : ∀ e v, inc e v = true → ∃ w, w ≠ v ∧ inc e w = true)
    (hIntersect : ∀ e f, e ≠ f →
      ∀ u v, inc e u = true → inc f u = true →
             inc e v = true → inc f v = true → u = v)
    (hShare : ∀ f, f ≠ e0 → inc f x = true → share f e0 = true) :
    ∀ a b : Vertex V E, a ≠ b →
      DoublyResolvesOn (sinkGateMarks e0 x) inc share a b := by
  have hDiffAway := diffAway_of_linear_intersections inc hDistinctEdges hEndpoint hSecond hIntersect
  exact cone_subdivision_sink_gate_linear inc share e0 x hGate hEndpoint hSecond
    (by intro f hf hfx u hfu hux
        cases hu0 : inc e0 u with
        | false => rfl
        | true =>
          have hEq : x = u := hIntersect e0 f (Ne.symm hf) x u hGate hfx hu0 hfu
          exact False.elim (hux hEq.symm))
    hShare hDiffAway

end ConeTreeDRS

#print axioms ConeTreeDRS.diffAway_of_linear_intersections
#print axioms ConeTreeDRS.cone_subdivision_sink_gate_linear_of_linear
