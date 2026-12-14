import Std
namespace ZeroCostSpecial62
theorem specialB_plus_other_leaf_cost (total bCost other : Int)
    (hB : 2 <= bCost) (ho : 1 <= other)
    (hdecomp : total = bCost + other) : 3 <= total := by omega
theorem zero_cost_tree_has_no_special (total bCost other : Int)
    (hB : 2 <= bCost) (ho : 1 <= other)
    (hdecomp : total = bCost + other) (hzero : total = 2) : False := by
  have h := specialB_plus_other_leaf_cost total bCost other hB ho hdecomp
  omega
theorem singleton_zero_cost_impossible (k p : Int)
    (hp : 0 <= p) (hcolor : p <= 2)
    (hsmall : k = 2 -> p = 0)
    (hcost : 2*k - 3 - p = 0) : False := by omega
#print axioms specialB_plus_other_leaf_cost
#print axioms zero_cost_tree_has_no_special
#print axioms singleton_zero_cost_impossible
end ZeroCostSpecial62
