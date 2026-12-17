import Std.Tactic
import DistinctMutualImage90

namespace Q88Charge90

-- The two q8 sites contribute the two remaining path counts p2+p3.
-- The exact zero/tag charge is the q12 general_count specialization with
-- Q=24, U=2 and at most one light odd saturated recipient (L=1).
theorem support_bound (B n S Du p T Z C o2 o3 : Nat)
    (hbudget : 24+Z=2*B+n+2*S+2+Du+p+C)
    (hrepeat : Z≤T+1+C) (ht : T≤2*B)
    (hunique : T=2*B → Z≤2*B)
    (hpar : S+Du+o2+o3≥8)
    (hDu : Du≤2) (ho2 : o2≤1) (ho3 : o3≤1) : n≤12 := by
  have hcharge := DistinctMutualImage90.general_count 24 B n S 2 Du p T Z C 1
    hbudget hrepeat ht hunique
  have hmain : n+2*S+2+Du+p≤24 := hcharge.2 (by omega)
  omega

-- The all-centre tag total is 48-4B.  Every supported saturated vertex
-- and each of the two unit sites has at least one path (two actual tags).
theorem tag_bound (B n : Nat)
    (htags : 2*n+4+4*B≤48) : n≤22-2*B := by omega

-- The q8 row itself and its site are nine distinct members of W.
theorem complete_support_range (B n : Nat)
    (hB : B≤6) (hn : 5≤n) (hcharge : n≤12)
    (htags : 2*n+4+4*B≤48) :
    5≤n ∧ n≤min 12 (22-2*B) := by omega

#print axioms support_bound
#print axioms tag_bound
#print axioms complete_support_range

end Q88Charge90
