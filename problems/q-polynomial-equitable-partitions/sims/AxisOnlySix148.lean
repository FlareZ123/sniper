import Lean

namespace AxisOnlySix148

/-- Four consecutive exact pair-sum trace identities force the odd
    labels lambda_1, lambda_3, lambda_5, lambda_7 into an arithmetic
    progression. -/
theorem odd_label_progression (l1 l2 l3 l4 l5 l6 l7 : Int)
    (h1 : l1 + l2 = l3 + l4)
    (h2 : l2 + l3 = l4 + l5)
    (h3 : l3 + l4 = l5 + l6)
    (h4 : l4 + l5 = l6 + l7) :
    l7 - l1 = 3 * (l3 - l1) := by
  omega

#print axioms odd_label_progression

end AxisOnlySix148
