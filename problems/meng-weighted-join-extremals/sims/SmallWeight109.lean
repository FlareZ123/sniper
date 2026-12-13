import Std

namespace SmallWeight109

-- All rational identities below are cleared of positive denominators.
theorem centered_loss (n k : Int) :
  k*(k-1)*(n*(n-1)-k*(k-1)) -
    2*k*(n-k)*(k-1)^2 = k*(k-1)*(n-k)*(n-k+1) := by
  grind

-- Convexity of the cleared block objective on a quasi-complete interval.
def quad (n k c r : Int) :=
  2*n*(k*(k-1)^2 + (2*k-1)*r + r*r) -
    6*(k*(k-1)/2+r)^2 + c*r

-- Use independent e0 to avoid rational or integer division in the algebra.
def block (n k e c r : Int) :=
  2*n*(k*(k-1)^2+(2*k-1)*r+r*r)-6*(e+r)^2+c*r

theorem chord_gap (n k e c r : Int) :
  (k-r)*block n k e c 0 + r*block n k e c k - k*block n k e c r =
    2*(n-3)*k*r*(k-r) := by
  unfold block
  grind

theorem product_lower (n k : Int) (hk : 2 ≤ k) (hkn : k ≤ n-1) :
  2*(n-2)*(n-1) ≤ k*(k-1)*(n-k)*(n-k+1) := by
  have h1 : 0 ≤ k-2 := by omega
  have h2 : 0 ≤ n-k-1 := by omega
  have h3 : 0 ≤ (k-2)*(n-k-1) := Int.mul_nonneg h1 h2
  have h4 : k*(n-k+1) ≥ 2*(n-1) := by grind
  have h5 : (k-1)*(n-k) ≥ n-2 := by grind
  have h6 : 0 ≤ n-2 := by omega
  have h7 : 0 ≤ 2*(n-1) := by omega
  have h8 := Int.mul_le_mul_of_nonneg_right h4 h6
  have h9 := Int.mul_le_mul_of_nonneg_left h5 (show 0 ≤ k*(n-k+1) by grind)
  grind

-- For n>=7 the least nontrivial pure-clique loss exceeds 9/8.
theorem gap7 (n : Int) (hn : 7 ≤ n) :
  9*n*n < 16*(n-2)*(n-1) := by
  have h1 : 0 ≤ n-7 := by omega
  have h2 : 0 ≤ (n-7)*(n-7) := Int.mul_nonneg h1 h1
  grind

theorem gap4 (n : Int) (hn : 4 ≤ n) :
  n*n < 4*(n-2)*(n-1) := by
  have h1 : 0 ≤ n-4 := by omega
  have h2 : 0 ≤ (n-4)*(n-4) := Int.mul_nonneg h1 h1
  grind

#print axioms centered_loss
#print axioms chord_gap
#print axioms product_lower
#print axioms gap7
#print axioms gap4
end SmallWeight109
