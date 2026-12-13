import Std

namespace GraphicalNet20

-- The two symmetrized forest bounds imply the sharp real bound.
theorem two_forest_upper (k x y l : Rat)
    (hx : x ≤ k) (h1 : l ≤ 3*y) (h2 : l ≤ 2*x-y) :
    2*l ≤ 3*k := by grind

-- Integer ceiling choice of the equal triangle weights.
theorem profile_lower (k : Nat) : 2*k-(k+1)/2 = (3*k)/2 := by omega

theorem symmetric_tree_bound (k y : Nat) (h1 : y ≤ k) (h2 : k ≤ 2*y) :
    3*(k+y)+2*(2*y)+k = 4*k+7*y ∧
    2*(3*k+3*y)-(4*k+7*y)=2*k-y := by omega

-- Any positive number of copies has maximal global slope at k=2.
theorem global_bound (ell k : Nat) (he : 0 < ell) (hk : 0 < k) :
    2*(ell*(3*k/2)+1) ≤ (3*ell+1)*k := by
  have h : 2*(3*k/2) ≤ 3*k := by omega
  by_cases hk1 : k=1
  · subst k
    simp
    omega
  · have h2 : 2 ≤ k := by omega
    have hl := Nat.mul_le_mul_left ell h
    grind

theorem level_two_attains (ell : Nat) :
    2*(ell*(3*2/2)+1)=(3*ell+1)*2 := by omega

#print axioms two_forest_upper
#print axioms profile_lower
#print axioms symmetric_tree_bound
#print axioms global_bound
#print axioms level_two_attains
end GraphicalNet20
