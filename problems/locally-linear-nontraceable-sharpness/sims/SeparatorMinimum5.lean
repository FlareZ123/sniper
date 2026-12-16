import Std

namespace LocallyLinear5

/-- Arithmetic shape of a putative obstruction below order 20. -/
theorem small_obstruction_shape
    (n s c u a : Nat)
    (hsmall : n < 20)
    (hs : 4 ≤ s)
    (hbad : s+2 ≤ c)
    (hpieces : c+a ≤ s+u)
    (hsize : 2*s+4*u ≤ n+a) :
    (s=4 ∨ s=5) ∧
      ((u=2 ∧ a=0) ∨ (u=3 ∧ a=1 ∧ s=4 ∧ n=19)) ∧
      c=s+2 ∧ c+a=s+u := by
  omega

/-- The analogous shape at order 20. d counts lost pieces. -/
theorem twenty_obstruction_shape
    (n s c u a d : Nat)
    (hn : n=20)
    (hs : 4 ≤ s)
    (hbad : s+2 ≤ c)
    (hpieces : c+a+d = s+u)
    (hsize : 2*s+4*u ≤ n+a) :
    (u=2 ∧ a=0 ∧ d=0 ∧ 4≤s ∧ s≤6 ∧ c=s+2) ∨
    (u=3 ∧ s=4 ∧ a≤1 ∧ d+a≤1 ∧ c+a+d=7) := by
  omega

/-- Two-connectivity and the incidence bound imply s≥4. -/
theorem separator_at_least_four (s c I e : Nat)
    (hbad : s+2 ≤ c) (hinc : 2*c ≤ I)
    (hupper : I ≤ s+2*e)
    (hedges : 2*e ≤ s*(s-1)) : 4 ≤ s := by
  by_cases h : 4 ≤ s
  · exact h
  have hs : s=0 ∨ s=1 ∨ s=2 ∨ s=3 := by omega
  rcases hs with rfl | rfl | rfl | rfl <;> simp at hedges <;> omega

/-- Exact incidence inequalities and small Mantel bounds force n≥20. -/
theorem no_small_separator
    (n s c u a e t I : Nat)
    (hs : 4 ≤ s)
    (hbad : s+2 ≤ c)
    (hpieces : c+a ≤ s+u)
    (hsize : 2*s+4*u ≤ n+a)
    (hlower : c+a=s+u → 2*c+2*u ≤ I)
    (hupper : I+3*t+2*a ≤ s+2*e)
    (hm4 : s=4 → 2*e ≤ 8+3*t)
    (hm5 : s=5 → 2*e ≤ 12+3*t) : 20 ≤ n := by
  by_cases h : 20 ≤ n
  · exact h
  have hshape := small_obstruction_shape n s c u a (by omega) hs hbad hpieces hsize
  obtain ⟨hss, huu, hc, heq⟩ := hshape
  have hi := hlower heq
  rcases hss with h4 | h5
  · have hm := hm4 h4; omega
  · have hm := hm5 h5; omega

/-- At the sharp order the separator has six vertices, exactly eight
components, two untouched cycles and no boundary edges or merges. -/
theorem twenty_separator_shape
    (s c u a d e t I : Nat)
    (hs : 4 ≤ s) (hbad : s+2 ≤ c)
    (hpieces : c+a+d=s+u)
    (hsize : 2*s+4*u ≤ 20+a)
    (hi : 2*c+2*u ≤ I+4*d)
    (hupper : I+3*t+2*a ≤ s+2*e)
    (hm4 : s=4 → 2*e ≤ 8+3*t)
    (hm5 : s=5 → 2*e ≤ 12+3*t) :
    s=6 ∧ c=8 ∧ u=2 ∧ a=0 ∧ d=0 := by
  rcases twenty_obstruction_shape 20 s c u a d rfl hs hbad hpieces hsize with h | h
  · obtain ⟨hu,ha,hd,h4,h6,hc⟩ := h
    have hs' : s=4 ∨ s=5 ∨ s=6 := by omega
    rcases hs' with h4' | h5' | h6'
    · have hm := hm4 h4'; omega
    · have hm := hm5 h5'; omega
    · omega
  · obtain ⟨hu,h4,ha,hd,hc⟩ := h
    have hm := hm4 h4
    omega

#print axioms small_obstruction_shape
#print axioms twenty_obstruction_shape
#print axioms separator_at_least_four
#print axioms no_small_separator
#print axioms twenty_separator_shape
end LocallyLinear5
