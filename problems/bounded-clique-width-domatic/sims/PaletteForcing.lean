import Lean

/-! Logical core of the three-label resource forcing gadget.
The graph-expression realization is specified in the companion manuscript. -/

theorem palette_forcing
    {Color I A S : Type}
    (twoColors : ∃ c d : Color, c ≠ d)
    (colA : I → A → Color) (colB : I → Color) (colS : S → Color)
    (rainbowA : ∀ i c, ∃ a, colA i a = c)
    (rainbowB : ∀ c, ∃ i, colB i = c)
    (rainbowPorts : ∀ i a c,
      colA i a = c ∨ colB i = c ∨ ∃ s, colS s = c) :
    ∀ c, ∃ s, colS s = c := by
  intro c
  obtain ⟨x, y, hxy⟩ := twoColors
  have h : ∃ d : Color, d ≠ c := by
    classical
    by_cases hx : x = c
    · exact ⟨y, fun hy => hxy (hx.trans hy.symm)⟩
    · exact ⟨x, hx⟩
  obtain ⟨d, hdc⟩ := h
  obtain ⟨i, hi⟩ := rainbowB d
  obtain ⟨a, ha⟩ := rainbowA i d
  rcases rainbowPorts i a c with h | h | h
  · exact False.elim (hdc (ha.symm.trans h))
  · exact False.elim (hdc (hi.symm.trans h))
  · exact h

#print axioms palette_forcing
