import Std
set_option autoImplicit false

-- Scalar checks for the analytic isolated-exception theorem.
theorem highColumnCandidates (n : Nat) (h : 4 ≤ n) : 3 ≤ n - 1 := by omega

theorem noShrinkDisjoint (s t : Nat) (hs : 4 ≤ s) (ht : 3 ≤ t)
    (hdisj : s + t ≤ 6) : False := by omega

theorem halfDensity (u v : Nat) (hu : 18 ≤ u) (hv : 18 ≤ v)
    (hd : u + v ≤ 36) : u = 18 ∧ v = 18 := by omega

theorem candidateCoverage (n hits : Nat) (hn : 3 ≤ n) (hh : hits ≤ 2) :
    1 ≤ n - hits := by omega

theorem sevenTriplesCapacity (n0 n1 : Nat)
    (h : 7*n0 + 3*n1 ≤ 14) : 2*n0 + n1 ≤ 4 := by omega

theorem sevenIncidenceBound (n0 n1 n2 : Nat)
    (hnum : n0 + n1 + n2 = 8) (h : 7*n0 + 3*n1 ≤ 14) :
    12 ≤ n1 + 2*n2 := by omega

theorem parityTransport (m t r : Nat) (h : m = t + r) (ht : t ≤ r) :
    (r - t) % 2 = m % 2 := by omega

#print axioms highColumnCandidates
#print axioms noShrinkDisjoint
#print axioms halfDensity
#print axioms candidateCoverage
#print axioms sevenTriplesCapacity
#print axioms sevenIncidenceBound
#print axioms parityTransport
