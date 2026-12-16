import Std

namespace StrictSeedPairBudget13

-- All quantities are signed integers so that a forest mask can have
-- negative excess when it has more than two components.
theorem refined_budget (c d t j C s u : Int)
    (hrank : d + t + j <= c + C + s - u) :
    d + (j-2*C) + (C-u) + (2*u-s+t) <= c := by omega

theorem theta_pair_impossible (c d t j C s u : Int)
    (hc : 1 <= c) (hleaves : 2*c <= d)
    (hmarks : 2*C <= j) (hcomp : s-t <= u+C)
    (hrank : d+t+j <= c+C+s-u) : False := by omega

theorem theta_local_component_budget (r k cy : Int)
     (hcy : 1 <= cy) (hattach : 2*r <= cy)
    (hmask : k <= r+2) : k <= 1+cy := by omega

theorem two_leaf_charges (d delta extra empty loss good bad : Int)
    (hempty : 0 <= empty)
    (hloss : 0 <= loss) (hgood : good <= d)
    (hbad : bad <= delta+extra)
    (hleaves : 2 <= good+bad)
    (hrank : d+delta+extra+empty+loss <= 1) : False := by omega

-- The exact nonnegative local summand for a marked leaf with its parent.
theorem marked_leaf_surplus (degree marks : Int)
    (hd : 1 <= degree) (hm : 2 <= marks) : 1 <= degree+marks-2 := by omega

end StrictSeedPairBudget13

#print axioms StrictSeedPairBudget13.refined_budget
#print axioms StrictSeedPairBudget13.theta_pair_impossible
#print axioms StrictSeedPairBudget13.theta_local_component_budget
#print axioms StrictSeedPairBudget13.two_leaf_charges
#print axioms StrictSeedPairBudget13.marked_leaf_surplus
