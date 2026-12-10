import Std

/-! Arithmetic core of the good-cubic virtual capacity bound.
The subspace product vanishing and symmetric tensor polarization are proved
in the accompanying manuscript, not asserted here. -/

theorem hyperplane_collision_bound (p C s : Int)
    (h : (4*p-7-C)+(3-s) ≤ 3*(p-1)) :
    p-1-s ≤ C := by omega

theorem subspace_collision_bound (P k cap r : Int)
    (h : k+r ≤ cap) : P-cap+r ≤ P-k := by omega

-- At p=5 in dimension four there are 156 projective hyperplanes.
-- An equal nonzero pair contributes 125, an unequal pair at most 25.
theorem two_equal_pairs (B score : Nat)
    (h : score ≤ 25*13+100*B) (hs : 511 ≤ score) : 2 ≤ B := by omega
theorem three_equal_pairs (B score : Nat)
    (h : score ≤ 25*13+100*B) (hs : 526 ≤ score) : 3 ≤ B := by omega
theorem projective_hyperplane_counts :
    (5^4-1:Nat)/4=156 ∧ 5^3=125 ∧ 5^2=25 := by decide

-- Uniform counting inequality after aggregating the collision requirements.
theorem aggregate_implies_majority (B p N score : Int)
    (h : score ≤ N*(4*p-7)+N*(p-1)*B) :
    score-N*(4*p-7) ≤ N*(p-1)*B := by omega

#print axioms hyperplane_collision_bound
#print axioms subspace_collision_bound
#print axioms two_equal_pairs
#print axioms three_equal_pairs
#print axioms projective_hyperplane_counts
#print axioms aggregate_implies_majority
