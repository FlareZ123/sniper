import Std

/-- At the lower obstruction n=2r-1, a pair-complement containing
    the fixed r-set has exactly r-3 outside points. -/
theorem outside_pair_count (r n u o : Nat) (hr : 3 ≤ r)
    (hn : n = 2*r-1) (hu : u+2=n) (ho : o+r=u) : o=r-3 := by omega

/-- A candidate r-subset containing both swapped points cannot
    avoid all earlier points in the co-pair domain. -/
theorem some_earlier (r o : Nat) (hr : 3 ≤ r) (ho : o=r-3) : 2+o<r := by omega

/-- There are enough later points in the full coordinate set to
    make a separate r-set with the swapped pair as its first two. -/
theorem enough_later (r n o : Nat) (hr : 3 ≤ r)
    (hn : n=2*r-1) (ho : o+r=n) : r-2≤o := by omega

/-- The active multiplicities are r singleton labels and one label
    repeated r-1 times. -/
theorem active_content (k r n : Nat) (hk : k≥4) (hr : r+1=k)
    (hn : n=2*k-3) : n=r+(r-1) ∧ r-1≥2 := by omega

#print axioms outside_pair_count
#print axioms some_earlier
#print axioms enough_later
#print axioms active_content
