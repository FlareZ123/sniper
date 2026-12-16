import Std.Tactic

namespace RegularStrata107

-- All variables represent aggregate integer sizes, without truncated subtraction.
theorem ordinary_root_blocks (k d f Fchild F : Int)
    (hc : Fchild=3*(k-1)-2*d)
    (hF : F=Fchild+d+f) (hs : F=3*k-2) : f=d+1 := by omega

theorem ordinary_root_capacity (m d f : Int) (hf : f=d+1)
    (hm : d+f ≤ m) : 2*d+1 ≤ m := by omega

theorem special_tail_length (m t d n L : Int)
    (hn : n=m*t+d+(m-1-d))
    (hL : L=4*t-d+(d+1)) : n-L=(m-4)*t+m-2 := by
  simp [Int.sub_mul]
  omega

-- The decorated crossing branch has two incoming p markers: one in a and
-- one in the tail. The second marker splits a tail free run, so f below
-- is the number of free y blocks BEFORE this split.
theorem crossing_branch_free (s t d f : Int) (hf : f=d+1) :
    (3*s-2)+2+(3*t-2*d)+d+f+1=3*(s+t+1)-1 := by omega

-- Actual parent calculation with separate branch size b.
theorem special_parent_exact (k b q f Fothers Fbranch : Int)
    (ho : Fothers=3*(k-1-b)-2*q)
    (hb : Fbranch=3*b-1)
    (hs : Fothers+q+Fbranch+f=3*k-2) : f=q+2 := by omega

theorem endpoint_subtree_slots (m n e Q : Int)
    (hQ : Q=m*n-(4*n-3+e)) : Q=(m-4)*n+3-e := by
  simp [Int.sub_mul]
  omega

theorem stable_binomial_top (m k d : Int) (hm : k ≤ m)
    (hd : d ≤ k-1) : 0 ≤ m-d-1 := by omega

theorem sharp_boundary_top (k : Int) : (k-1)-(k-1)-1 = -1 := by omega

end RegularStrata107

#print axioms RegularStrata107.ordinary_root_blocks
#print axioms RegularStrata107.ordinary_root_capacity
#print axioms RegularStrata107.special_tail_length
#print axioms RegularStrata107.crossing_branch_free
#print axioms RegularStrata107.special_parent_exact
#print axioms RegularStrata107.endpoint_subtree_slots
#print axioms RegularStrata107.stable_binomial_top
#print axioms RegularStrata107.sharp_boundary_top
