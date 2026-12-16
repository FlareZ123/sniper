import Std

-- The maximal-part affine decomposition after taking first differences.

theorem capacity_difference_general (x h k s z : Int)
    (hs : (1-x)*s = x-z) :
    (1-x)*(h+k+(s-1)*h*k) = (1-x)*(h+k)+(2*x-1)*h*k-z*h*k := by
  grind

theorem capacity_affine (x h k : Int) :
    (1-x)*(h+k)+(2*x-1)*h*k = (1-x)*k+((1-x)+(2*x-1)*k)*h := by
  grind

theorem middle_bound (a b W n : Int) (h : 2*a+b >= W+1)
    (hn : a+1 <= n) (hn' : n <= W-a+1) :
    W-a-b+2 <= n ∧ n-a-1 <= b := by omega

theorem mixed_capacity_first (a b R n : Int) (h : b >= R-a+1)
    (hn : a+1 <= n) (hn' : n <= R+1) :
    R-b+2 <= n ∧ n-a-1 <= b := by omega

theorem union_terms (a b x h k : Int) :
    h+k+(x-1)*h*k = h+k-h*k+x*h*k := by grind

#print axioms capacity_difference_general
#print axioms capacity_affine
#print axioms middle_bound
#print axioms mixed_capacity_first
#print axioms union_terms
