import Std

namespace SchneiderFanCount39

/-- In a triangulated antipodal spherical fan with m antipodal pairs,
    there are 3m-3 edge orbits. Without double adjacencies, at most
    m(m-1)/2 unordered distinct pairs are available. -/
theorem minimum_pairs (m : Nat) (hm : 3 ≤ m)
    (h : 2 * (3*m - 3) ≤ m*(m-1)) : 6 ≤ m := by
  by_cases h6 : 6 ≤ m
  · exact h6
  · have hcases : m = 3 ∨ m = 4 ∨ m = 5 := by omega
    rcases hcases with h3 | h4 | h5 <;> subst m <;> omega

/-- Euler and face-edge incidence give the edge-orbit count. -/
theorem triangulated_edges (m e f : Nat)
    (hEuler : 2*m + 2*f = 2*e + 2)
    (hIncidence : 3*(2*f) = 2*(2*e)) : e = 3*m - 3 := by omega

/-- At the equality case six, all fifteen pairs must be occupied. -/
theorem equality_six (e : Nat) (h : e = 3*6-3) : e = 15 := by omega

#print axioms minimum_pairs
#print axioms triangulated_edges
#print axioms equality_six
end SchneiderFanCount39
