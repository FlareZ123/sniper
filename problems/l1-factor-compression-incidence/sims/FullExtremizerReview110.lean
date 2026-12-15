import Lean
open Lean
open Lean.Grind

namespace FullExtremizerReview110

/-- In a basis of r-1 disjoint exceptional supports, where each support has
    size one or two, at most one support can have size two. -/
theorem at_most_one_two_point_support (r k : Nat)
    (_hk : k <= r - 1)
    (hcount : 2 * k + (r - 1 - k) <= r) :
    k <= 1 := by
  omega

/-- Two distinct two-point supports cannot be disjointly accommodated among
    the r coordinates of an (r-1)-element dual basis. -/
theorem no_two_two_point_supports (r k : Nat)
    (hkr : 2 <= r)
    (hk : 2 <= k)
    (hcount : 2 * k + (r - 1 - k) <= r) :
    False := by
  have h := at_most_one_two_point_support r k (by omega) hcount
  omega

#print axioms at_most_one_two_point_support
#print axioms no_two_two_point_supports

end FullExtremizerReview110
