import Std

namespace LargeSlackPressure114

/-- Even defect, interior rich site plus the ordinary blocks. -/
theorem even_interior (m q : Nat) (hq : m+1 <= q) :
    2*(m+1)-1-1 = 2*m ∧
    (m+1)+(q-(m+1)) = q ∧
    3+2*(q-(m+1)) = 2*q+1-2*m := by omega

/-- Odd defect, two nonempty sites plus the ordinary blocks. -/
theorem odd_interior (m q : Nat) (hq : m+2 <= q) :
    2*(m+2)-2-1 = 2*m+1 ∧
    (m+2)+(q-(m+2)) = q ∧
    4+2*(q-(m+2)) = 2*q+1-(2*m+1) := by omega

/-- Odd boundary defect occurs in one exterior rich run. -/
theorem odd_exterior (m : Nat) :
    2*(m+1)-1 = 2*m+1 ∧ 2*(m+1)+1-(2*m+1) = 2 := by omega

/-- Even boundary defect is the one-base case. -/
theorem even_one_base (m : Nat) : 2*m+1-2*m = 1 := by omega

/-- Prepending and appending a one-extra site and a bare atom preserves defect. -/
theorem nonempty_extension (p q : Nat) (hp : p <= q) :
    2*(q+2)-(p+2)-1 = 2*q+1-p := by omega

/-- For a fixed number of positive interiors, subtracting 1 from each yields
    exactly the stars-and-bars remaining defect budget. -/
theorem defect_list_budget (r k dsum left right : Nat)
    (h : dsum+left+right = r) (hk : k <= dsum) :
    dsum-k+left+right = r-k := by omega

/-- The extra count not used by positive defects is the ordinary length budget. -/
theorem ordinary_budget (q j l : Nat) (h : j+l=q) : l=q-j ∧ l<=q := by omega

/-- Loss of half the singleton mass lies between the floor and ceil. -/
theorem singleton_floor (r s : Nat) (h : s<=r) :
    s/2 <= r/2-(r-s)/2 ∧ r/2-(r-s)/2 <= (s+1)/2 := by omega

theorem singleton_twice (r s : Nat) (h : s<=r) :
    s <= 2*(r/2-(r-s)/2)+1 ∧ 2*(r/2-(r-s)/2) <= s+1 := by omega

#print axioms even_interior
#print axioms odd_interior
#print axioms odd_exterior
#print axioms even_one_base
#print axioms nonempty_extension
#print axioms defect_list_budget
#print axioms ordinary_budget
#print axioms singleton_floor
#print axioms singleton_twice

end LargeSlackPressure114
