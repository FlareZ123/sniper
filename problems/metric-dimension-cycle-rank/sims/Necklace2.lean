import Std

namespace Necklace2

-- All positions are doubled integers. K is the doubled half circumference.
theorem left_direct (K d x s j : Int)
    (hd : d < K) (hs : s ≤ d) (hj : 0 < j) :
    x+s < min (2*K+x-s) (x+s+2*j) := by
  simp only [Int.lt_min]
  omega

theorem right_reflected (K d m x s j : Int)
    (hd : d < K) (hm : 0 ≤ m) (hj : 2 ≤ j) (hms : d-1 ≤ m+s) :
    2*d-x-s < min (2*K+2*m-x-s) (2*m-x+s+2*j) := by
  simp only [Int.lt_min]
  omega

theorem external_witness (K d m x s j a : Int)
    (hd : d+1 < K) (hx : x ≤ d) (hs : s ≤ m+1)
    (ha : 0 ≤ a) (hj : j = x-m+a) :
    x+s ≤ min (2*K+2*m-x-s) (2*m-x+s+2*j) ∧
    (0 < a → x+s < min (2*K+2*m-x-s) (2*m-x+s+2*j)) ∧
    (a = 0 → x+s = min (2*K+2*m-x-s) (2*m-x+s+2*j)) := by
  have h1 : x+s < 2*K+2*m-x-s := by omega
  have h2 : x+s ≤ 2*m-x+s+2*j := by omega
  constructor
  · simp only [Int.le_min]; omega
  constructor
  · intro h; simp only [Int.lt_min]; omega
  · intro h; have h3 : 2*m-x+s+2*j = x+s := by omega
    rw [h3, Int.min_eq_right (Int.le_of_lt h1)]

theorem two_block_cut (x y m r l : Int)
    (h1 : x+y-m ≤ r) (h2 : l ≤ x+y-m) (h3 : r ≤ l) :
    r=l ∧ x+y-m=r := by omega

theorem two_block_route (x y m r s : Int) (h : x+y-m=r) :
    y-s+(x+y-2*m)=2*r-x-s := by omega

theorem adjacent_bad_side (x q s : Int) (hx : x ≤ q) :
    s-q ≤ s+q-2*x ∧ (x<q → s-q < s+q-2*x) := by omega

theorem opposite_arc (ell alpha beta X S : Int)
    (ha : 0 < alpha) (hb : beta < ell) :
    min (X+S-2*alpha) (2*beta-X-S) < min (X+S) (2*ell-X-S) := by
  simp only [Int.lt_min]
  constructor
  · exact Int.lt_of_le_of_lt (Int.min_le_left _ _) (by omega)
  · exact Int.lt_of_le_of_lt (Int.min_le_right _ _) (by omega)

theorem opposite_arc_boundary (ell alpha X S d : Int)
    (ha : 0 < alpha)
    (hu : d ≤ min (X+S-2*alpha) (2*ell-X-S))
    (he : d = min (X+S) (2*ell-X-S)) :
    d=2*ell-X-S := by
  have h : d < X+S := by
    have h' := Int.le_trans hu (Int.min_le_left _ _); omega
  rw [Int.min_def] at he
  split at he <;> omega

theorem plateau_to_right (beta X Y S : Int) (h : beta ≤ Y) :
    2*beta-X-S ≤ 2*Y-X-S ∧ (beta<Y → 2*beta-X-S < 2*Y-X-S) := by omega

theorem block_local_comparison (x m j a : Int) (ha : 0 ≤ a)
    (h : 2*x-2*m-j ≤ j-2*a) :
    0 ≤ m-x+j ∧ (0<a → 0<m-x+j) := by omega

theorem double_grid_no_two (z x y q : Int)
    (hz : z % 2 = 0) (hx : x % 2 = 0) (hy : y % 2 = 0)
    (h1 : z ≤ x) (h2 : x < y) (h3 : y ≤ q) (h4 : q ≤ z+1) : False := by omega

end Necklace2

#print axioms Necklace2.left_direct
#print axioms Necklace2.right_reflected
#print axioms Necklace2.external_witness
#print axioms Necklace2.two_block_cut
#print axioms Necklace2.two_block_route
#print axioms Necklace2.adjacent_bad_side
#print axioms Necklace2.opposite_arc
#print axioms Necklace2.opposite_arc_boundary
#print axioms Necklace2.plateau_to_right
#print axioms Necklace2.block_local_comparison
#print axioms Necklace2.double_grid_no_two
