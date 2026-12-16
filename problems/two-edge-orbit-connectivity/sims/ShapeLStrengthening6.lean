import Std

/-!
Agent 6: exact arithmetic supporting the new shape-(L) strengthening.

The statements below are conditional only on the displayed natural-number
parameters.  Extraction of atom parameters from a graph, identification of a
least prime factor, and the graph-theoretic orbit-mark incidence estimate
`r ≤ 2*(t-1)` are separate analytic obligations.  No graph assertion is hidden
in a definition or assumed by a tactic.
-/

namespace ShapeLStrengthening6

/-- If both the atom size and its outside degree are at least two, the
    atom-edge count is at least twice the vertex degree minus two. -/
theorem atom_edge_two_sided_lower (a b r d : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hr : r < a) (hd : d = r+b) :
    2*d ≤ a*b+2 := by
  have hfactor := Nat.mul_le_mul_left (a-2) hb
  have hsplit : a*b = (a-2)*b + 2*b := by
    calc
      a*b = (a-2+2)*b := by rw [Nat.sub_add_cancel ha]
      _ = (a-2)*b + 2*b := by rw [Nat.add_mul]
  omega

/-- The proper divisor parameter has room for a strict two-unit gap whenever
    the composite degree is at least six.  The excluded degree four is exact. -/
theorem divisor_gap (p t d : Nat)
    (hp : 2 ≤ p) (_ht : 2 ≤ t) (hd : d = p*t) (hd6 : 6 ≤ d) :
    t+2 < d := by
  have hfactor := Nat.mul_le_mul_right t hp
  by_cases ht2 : t = 2
  · omega
  · omega

/-- The putative `κ=p+1`, `k=p` boundary forces outside degree one and fixes
    every remaining arithmetic parameter. -/
theorem next_boundary_rigidity (a b r d p t : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a) (hd : d = r+b)
    (hdegree : d = p*t) (hp : 2 ≤ p) (ht : 2 ≤ t) (hd6 : 6 ≤ d)
    (hcount : a*b = (p+1)*t) :
    b = 1 ∧ a = (p+1)*t ∧ r+1 = d := by
  have hsum : a*b = d+t := by
    calc
      a*b = (p+1)*t := hcount
      _ = p*t+t := by simp only [Nat.add_mul, Nat.one_mul]
      _ = d+t := by rw [← hdegree]
  have hgap := divisor_gap p t d hp ht hdegree hd6
  have hb1 : b = 1 := by
    by_cases h : b = 1
    · exact h
    · have hb2 : 2 ≤ b := by omega
      have hlow := atom_edge_two_sided_lower a b r d ha hb2 hr hd
      omega
  subst b
  simp only [Nat.mul_one] at hcount
  exact ⟨rfl, hcount, by omega⟩

/-- The boundary's internal degree strictly exceeds the proposed analytic
    orbit-mark incidence upper bound. -/
theorem boundary_exceeds_mark_bound (p t r : Nat)
    (hp : 2 ≤ p) (ht : 2 ≤ t) (hr : r+1 = p*t) :
    2*(t-1) < r := by
  have hfactor := Nat.mul_le_mul_right t hp
  omega

/-- Arithmetic contradiction once the graph-theoretic mark bound has been
    established independently. -/
theorem next_boundary_impossible_with_mark_bound (a b r d p t : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a) (hd : d = r+b)
    (hdegree : d = p*t) (hp : 2 ≤ p) (ht : 2 ≤ t) (hd6 : 6 ≤ d)
    (hcount : a*b = (p+1)*t) (hmark : r ≤ 2*(t-1)) : False := by
  have hrig := next_boundary_rigidity a b r d p t ha hb hr hd hdegree hp ht hd6 hcount
  have hlarge := boundary_exceeds_mark_bound p t r hp ht (hrig.2.2.trans hdegree)
  omega

#print atom_edge_two_sided_lower
#print divisor_gap
#print next_boundary_rigidity
#print boundary_exceeds_mark_bound
#print axioms atom_edge_two_sided_lower
#print axioms divisor_gap
#print axioms next_boundary_rigidity
#print axioms boundary_exceeds_mark_bound
#print axioms next_boundary_impossible_with_mark_bound

end ShapeLStrengthening6
