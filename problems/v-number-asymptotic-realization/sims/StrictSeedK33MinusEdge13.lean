import Std

namespace StrictSeedK33MinusEdge13

-- A nonempty forest cannot have minimum degree two.
theorem forest_degree_contradiction (n e : Nat)
    (_hn : 0 < n) (he : e + 1 <= n) (hd : 2*n <= 2*e) : False := by omega

-- In the W forest every component has at least two mixed leaves.
theorem leaf_deficit (w e c m : Nat)
    (hforest : e + c = w) (hdegree : 2*w <= 2*e + m) : 2*c <= m := by omega

-- Sum the codegree requirements in each induced W_u forest.
theorem marked_forest_deficit (n e c j : Nat)
    (hforest : e + c = n) (hdegree : 2*n <= 2*e + j) : 2*c <= j := by omega

-- Exact triangle count versus cycle rank; e is the number of W edges,
-- T is the total W--U edge count, E is the sum of W_u edge counts.
theorem rank_reduction (w e c u s t m j T E C : Int)
    (hw : e = w-c) (hU : E = T-C)
    (hrank : m + e + t + j + E <= w + s + T - u) :
    m + t + j <= c + C + s - u := by omega

-- The U masks in a K2,2 forest have at most two components per mask.
-- The inequality below contradicts the mixed-leaf and mark budgets.
theorem cross_pair_impossible (c m u s t j C : Int)
    (hc : 1 <= c) (hleaves : 2*c <= m) (hmarks : 2*C <= j)
    (hcomponents : u <= C) (hmask : s-t <= 2*u)
    (hrank : m+t+j <= c+C+s-u) : False := by omega

-- The same argument gives a useful quantitative bound for any two-color
-- internal mask whose remaining-link masks have component budget <= 2u.
theorem general_rank_budget (c d u s t j C : Int)
    (hmarks : 2*C <= j) (hcomponents : u <= C) (hmask : s-t <= 2*u)
    (hrank : d+t+j <= c+C+s-u) : d <= c := by omega

end StrictSeedK33MinusEdge13

#print axioms StrictSeedK33MinusEdge13.forest_degree_contradiction
#print axioms StrictSeedK33MinusEdge13.leaf_deficit
#print axioms StrictSeedK33MinusEdge13.marked_forest_deficit
#print axioms StrictSeedK33MinusEdge13.rank_reduction
#print axioms StrictSeedK33MinusEdge13.cross_pair_impossible
#print axioms StrictSeedK33MinusEdge13.general_rank_budget
