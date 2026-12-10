import Std

namespace StrictSeedPairClosure13

-- Adding the W-W triangles with the missed color z refines the old budget.
theorem extra_triangle_budget (c d t j C s u ez : Int)
    (hrank : d+ez+t+j <= c+C+s-u) :
    d+ez+(j-2*C)+(C-u)+(2*u-s+t) <= c := by omega

-- Each isolated component costs one; each nontrivial component costs two.
theorem component_contradiction (c iso nontriv pos leaf posleaf neg ez bu bz : Int)
    (hc : c = iso+nontriv) (hne : 1 <= nontriv)
    (hpos : iso+posleaf <= pos) (hleaf : 2*nontriv <= leaf)
    (hz : 2*(ez+bz) >= 2*neg+2*(leaf-posleaf)-2*bu)
    (hbudget : pos-neg+ez+bu+bz <= c) : False := by omega

-- For z-containing U masks, reserving two isolated-color incidences
-- when k=2 makes the remaining shared-mark charge available at half rate.
theorem half_mark_reserve (j cy k b a : Int)
    (hcodeg : 2*cy <= j) (hb : b = j-cy+1-k)
    (hreserve : a+2*(k-1) <= j) : a <= 2*b := by omega

-- Negative and certain zero-cost leaves each demand two common neighbors
-- on their edge to z. Each z-triangle edge can be charged at most twice.
theorem missed_color_charge (n r e incidence budget : Int)
    (hneed : 2*n <= r+incidence) (hedge : r <= 2*e)
    (hbudget : incidence <= 2*budget) : n <= e+budget := by omega

-- A split witness has at least two neighbor-forest components, thus J>=4.
theorem split_quarter_mark_budget (j cy k b : Int)
    (hc : 2 <= cy) (hk : k <= 2) (hmarks : 2*cy <= j)
    (hb : b = j-cy+1-k) : j <= 4*b := by omega

theorem split_equality (j cy k b : Int)
    (hc : 2 <= cy) (hk : k <= 2) (hmarks : 2*cy <= j)
    (hb : b = j-cy+1-k) (heq : j = 4*b) :
    j = 4 /\ cy = 2 /\ k = 2 /\ j-2*cy = 0 := by omega

-- Global equality forces no positive leaf and no unused charge.
theorem opposite_pair_equality (c d leaf good zero bu : Int)
    (hleaf : 2*c <= leaf) (hpartition : leaf = good+zero)
    (hg : 0 <= good) (hd : good <= d)
    (hz : zero <= 2*bu) (hbudget : d+bu <= c) :
    good = 0 /\ d = 0 /\ leaf = 2*c /\ zero = 2*bu := by omega

end StrictSeedPairClosure13

#print axioms StrictSeedPairClosure13.extra_triangle_budget
#print axioms StrictSeedPairClosure13.component_contradiction
#print axioms StrictSeedPairClosure13.half_mark_reserve
#print axioms StrictSeedPairClosure13.missed_color_charge
#print axioms StrictSeedPairClosure13.split_quarter_mark_budget
#print axioms StrictSeedPairClosure13.split_equality
#print axioms StrictSeedPairClosure13.opposite_pair_equality
