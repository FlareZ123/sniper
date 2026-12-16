import CubicUniversal21
open CubicUniversal21 Lean.Grind

namespace CubicUniversalComplete
variable {R : Type} [CommRing R]

theorem leResidueRefl (p a : R) : LeResidue p a a := by
  exact ⟨1, 0, by grind⟩

theorem leResidueTrans {p a b c : R} (h1 : LeResidue p a b) (h2 : LeResidue p b c) :
    LeResidue p a c := residueTrans h1 h2

/-- Select a maximal principal residue ideal from any nonempty finite list. -/
theorem maxList (p : R) (ch : Chain p) :
    ∀ l : List R, l ≠ [] -> ∃ x, x ∈ l ∧ ∀ y, y ∈ l -> LeResidue p y x := by
  intro l
  induction l with
  | nil => intro h; contradiction
  | cons a l ih =>
      intro _
      by_cases hl : l = []
      · subst l
        refine ⟨a, by simp, ?_⟩
        intro y hy
        simp at hy
        subst y
        exact leResidueRefl p a
      · obtain ⟨x, hx, hdom⟩ := ih hl
        rcases ch a x with hax | hxa
        · refine ⟨x, by simp [hx], ?_⟩
          intro y hy
          simp only [List.mem_cons] at hy
          rcases hy with rfl | hy
          · exact hax
          · exact hdom y hy
        · refine ⟨a, by simp, ?_⟩
          intro y hy
          simp only [List.mem_cons] at hy
          rcases hy with rfl | hy
          · exact leResidueRefl p y
          · exact leResidueTrans (hdom y hy) hxa

/-- Five cube-zero factors vanish when one residue class dominates the other four. -/
theorem fiveDominated (p x y1 y2 y3 y4 : R) (hp : p^5=0) (hx : x^3=0)
    (ch : Chain p)
    (h1 : LeResidue p y1 x) (h2 : LeResidue p y2 x)
    (h3 : LeResidue p y3 x) (h4 : LeResidue p y4 x)
    (hy1 : y1^3=0) (hy2 : y2^3=0) (hy3 : y3^3=0) (hy4 : y4^3=0) :
    x*y1*y2*y3*y4=0 := by
  obtain ⟨a1,b1,e1⟩ := h1
  obtain ⟨a2,b2,e2⟩ := h2
  obtain ⟨a3,b3,e3⟩ := h3
  obtain ⟨a4,b4,e4⟩ := h4
  have H1 : (a1*x+p*b1)^3=0 := by rw [← e1]; exact hy1
  have H2 : (a2*x+p*b2)^3=0 := by rw [← e2]; exact hy2
  have H3 : (a3*x+p*b3)^3=0 := by rw [← e3]; exact hy3
  have H4 : (a4*x+p*b4)^3=0 := by rw [← e4]; exact hy4
  have core := universalBase p x a1 a2 a3 a4 b1 b2 b3 b4 hp hx ch H1 H2 H3 H4
  simpa [e1,e2,e3,e4] using core

/-- Full five-factor theorem for the cubic chain-reduction ring class. -/
theorem fiveFactors (p x1 x2 x3 x4 x5 : R) (hp : p^5=0) (ch : Chain p)
    (h1 : x1^3=0) (h2 : x2^3=0) (h3 : x3^3=0) (h4 : x4^3=0) (h5 : x5^3=0) :
    x1*x2*x3*x4*x5=0 := by
  obtain ⟨x, hxmem, hdom⟩ := maxList p ch [x1,x2,x3,x4,x5] (by simp)
  simp at hxmem
  rcases hxmem with h | h | h | h | h
  · subst x
    exact fiveDominated p x1 x2 x3 x4 x5 hp h1 ch
      (hdom x2 (by simp)) (hdom x3 (by simp)) (hdom x4 (by simp)) (hdom x5 (by simp)) h2 h3 h4 h5
  · subst x
    have core := fiveDominated p x2 x1 x3 x4 x5 hp h2 ch
      (hdom x1 (by simp)) (hdom x3 (by simp)) (hdom x4 (by simp)) (hdom x5 (by simp)) h1 h3 h4 h5
    grind
  · subst x
    have core := fiveDominated p x3 x1 x2 x4 x5 hp h3 ch
      (hdom x1 (by simp)) (hdom x2 (by simp)) (hdom x4 (by simp)) (hdom x5 (by simp)) h1 h2 h4 h5
    grind
  · subst x
    have core := fiveDominated p x4 x1 x2 x3 x5 hp h4 ch
      (hdom x1 (by simp)) (hdom x2 (by simp)) (hdom x3 (by simp)) (hdom x5 (by simp)) h1 h2 h3 h5
    grind
  · subst x
    have core := fiveDominated p x5 x1 x2 x3 x4 hp h5 ch
      (hdom x1 (by simp)) (hdom x2 (by simp)) (hdom x3 (by simp)) (hdom x4 (by simp)) h1 h2 h3 h4
    grind

end CubicUniversalComplete

#print axioms CubicUniversalComplete.maxList
#print axioms CubicUniversalComplete.fiveDominated
#print axioms CubicUniversalComplete.fiveFactors
