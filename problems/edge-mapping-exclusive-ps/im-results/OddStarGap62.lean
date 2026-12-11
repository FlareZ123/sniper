import Lean

namespace OddStarGap62

-- A group of five is either wholly on the unique path, or leaves at
-- least three vertices in one alternating cycle.
theorem group_path_count (p : Int) (hp : 0 ≤ p) (h5 : p ≤ 5)
    (hr : 5-p = 0 ∨ 3 ≤ 5-p) : p = 0 ∨ p = 1 ∨ p = 2 ∨ p = 5 := by omega

-- Groups with one or two path vertices have their remaining cycle
-- vertices in equal-sized paired groups; hence their multiplicities
-- are even. An odd path therefore needs a fully occupied group.
theorem odd_path_needs_full_group (m a b c e f g : Int)
    (hm : m = a+2*b+5*c) (ho : m = 2*g+1)
    (ha : a = 2*e) (hb : b = 2*f) (hc : 0 ≤ c) : 1 ≤ c := by omega

-- The internal vertices of a long odd path alternate A,B,A,...,A.
-- Its endpoints avoid A and at most two lie in B. If any group is
-- fully occupied, it must be A or B. Only length eleven remains.
theorem odd_long_path_shape (l x : Int)
    (hl : 2 ≤ l) (hx0 : 0 ≤ x) (hx2 : x ≤ 2)
    (ha : l = 1 ∨ l = 2 ∨ l = 5)
    (hb : l-1+x = 1 ∨ l-1+x = 2 ∨ l-1+x = 5)
    (hf : l = 5 ∨ l-1+x = 5) : l = 5 ∧ x = 1 := by omega

-- In the remaining length-eleven shape, one endpoint lies in neither
-- A nor B, producing exactly one group with a single path vertex.
theorem odd_long_path_final (x a e : Int) (hx : x = 1)
    (ha : a = 2-x) (he : a = 2*e) : False := by omega

-- Each vertex supplies either residual incidences or unmatched slots.
theorem vertex_charge (r u : Int) (hr : 0 ≤ r) (hu : 0 ≤ u)
    (h0 : r = 0 → 4 ≤ u) (h1 : r = 1 → 2 ≤ u) : 4 ≤ 2*r+u := by
  by_cases e0 : r = 0
  · have := h0 e0; omega
  by_cases e1 : r = 1
  · have := h1 e1; omega
  omega

-- All unmatched slots inject into the two image endpoints of a
-- residual leaf occurrence. Together with residual incidences this
-- gives four charges per saturated vertex and four per residual leaf.
theorem global_bound (n S R U Q K D m : Int)
    (hS : 4*S ≤ 2*R+U) (hR : R ≤ Q) (hU : U ≤ 2*Q)
    (hQ : Q ≤ 4*K) (hUnsat : n-S ≤ K) (hK : K = D*n-2*m) :
    10*m ≤ 5*(D*n)-n := by omega

#print axioms group_path_count
#print axioms odd_path_needs_full_group
#print axioms odd_long_path_shape
#print axioms odd_long_path_final
#print axioms vertex_charge
#print axioms global_bound
end OddStarGap62
