import Std

set_option warningAsError true

namespace SharpOtherGrassmann58

/-- The symmetric and mixed modules have M=n(n+1)/2. -/
theorem plus_near_exponent (n : Int) (hn : 96 ≤ n) :
    8*n+20+3*n*(n+1)-4*(n-2)*(n-7) ≤ 4*(23-n) := by
  have h0 : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn h0
  have he : (8*n+20+3*n*(n+1)-4*(n-2)*(n-7))-4*(23-n) =
      -n*n+51*n-128 := by grind
  grind

theorem plus_far_exponent (n L : Int) (hn : 96 ≤ n) (hL : 16*n ≤ L) :
    4*L+12*n+3*n*(n+1)-2*(L-2*n)*(n-7) ≤ 4*(23-n) := by
  have ha : 0 ≤ L-16*n := by omega
  have hb : 2*(9-n) ≤ 0 := by omega
  have hc := Int.mul_nonpos_of_nonneg_of_nonpos ha hb
  have h0 : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn h0
  have he : (4*L+12*n+3*n*(n+1)-2*(L-2*n)*(n-7))-4*(23-n) =
      (L-16*n)*(2*(9-n)) + (-25*n*n+279*n-92) := by grind
  grind

theorem mixed_scalar_exponent (n : Int) (hn : 96 ≤ n) :
    4+3*n*(n+1)-4*n*(n-7) ≤ 4*(23-n) := by
  have h0 : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn h0
  have he : (4+3*n*(n+1)-4*n*(n-7))-4*(23-n) =
      -n*n+35*n-88 := by grind
  grind

/-- Full tensor square: d=2 is sufficient. -/
theorem tensor_small_dimension (n d r : Int)
    (hd : 2 ≤ d) (hdn : d ≤ n-6) (hr : n ≤ r) :
    d*d+d-d*r ≤ 6-2*r := by
  have h1 : 0 ≤ d-2 := by omega
  have h2 : d+3-r ≤ 0 := by omega
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  have he : (d-2)*(d+3-r) = (d*d+d-d*r)-(6-2*r) := by grind
  omega

theorem tensor_small_rank (n s : Int)
    (hn : 96 ≤ n) (hs : 1 ≤ s) (hs' : s ≤ 15) :
    -2*n*s+8*s*s ≤ -2*n+8 := by
  have h1 : 0 ≤ s-1 := by omega
  have h2 : 8*(s+1)-2*n ≤ 0 := by omega
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  have he : (s-1)*(8*(s+1)-2*n) = (-2*n*s+8*s*s)-(-2*n+8) := by grind
  omega

theorem tensor_large_rank (n s : Int)
    (hn : 96 ≤ n) (hs : 1 ≤ s) (hs' : s ≤ 15) :
    2*n*s-2*s*(n-2*s)*(n-7) ≤ 2*n-2*(n-2)*(n-7) := by
  have h1 : 0 ≤ s-1 := by omega
  have ha : 0 ≤ n-7 := by omega
  have hc : n-2*(s+1) ≥ 3 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hc ha
  have h2 : 2*n-2*(n-2*(s+1))*(n-7) ≤ 0 := by grind
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  have he : (s-1)*(2*n-2*(n-2*(s+1))*(n-7)) =
      (2*n*s-2*s*(n-2*s)*(n-7))-(2*n-2*(n-2)*(n-7)) := by grind
  omega

theorem tensor_near_exponent (n : Int) (hn : 96 ≤ n) :
    4*n+10+3*n*n-4*(n-2)*(n-7) ≤ 2*(19-2*n) := by
  have h0 : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn h0
  have he : (4*n+10+3*n*n-4*(n-2)*(n-7))-2*(19-2*n) =
      -n*n+44*n-84 := by grind
  grind

theorem tensor_far_exponent (n L : Int) (hn : 96 ≤ n) (hL : 16*n ≤ L) :
    2*L+6*n+3*n*n-2*L*(n-7) ≤ 2*(19-2*n) := by
  have ha : 0 ≤ L-16*n := by omega
  have hb : 2*(8-n) ≤ 0 := by omega
  have hc := Int.mul_nonpos_of_nonneg_of_nonpos ha hb
  have h0 : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn h0
  have he : (2*L+6*n+3*n*n-2*L*(n-7))-2*(19-2*n) =
      (L-16*n)*(2*(8-n)) + (-29*n*n+266*n-38) := by grind
  grind

/-- Twice the logarithmic exponent, avoiding division. -/
def F2 (sig n ell : Int) : Int := (ell-n)*(n*(n+sig)-2*(ell-n))-2*n*n

def D2 (sig n ell : Int) : Int := F2 sig (n+1) ell - F2 sig n ell

theorem discrete_concavity (sig n ell : Int)
    (hsg : -1 ≤ sig) (hn : ell ≤ 2*n) (h0 : 0 ≤ ell) :
    D2 sig (n+1) ell < D2 sig n ell := by
  unfold D2 F2
  grind

theorem alt_values (t : Int) :
    F2 (-1) (2*t) (3*t) = 2*(2*t*t*t-6*t*t) ∧
    F2 (-1) (2*t-1) (3*t) = 2*(2*t*t*t-6*t*t-1) ∧
    F2 (-1) (2*t) (3*t+1) = 2*(2*t*t*t-4*t*t-3*t-1) ∧
    F2 (-1) (2*t+1) (3*t+2) = 2*(2*t*t*t-2*t*t-5*t-2) := by
  unfold F2
  repeat' apply And.intro
  all_goals grind

theorem mixed_values (t : Int) :
    F2 1 (2*t-1) (3*t) = 2*(2*t*t*t-4*t*t+t-2) ∧
    F2 1 (2*t) (3*t+1) = 2*(2*t*t*t-2*t*t-t-1) ∧
    F2 1 (2*t+1) (3*t+2) = 2*(2*t*t*t-2*t-1) ∧
    F2 1 (2*t) (3*t+2) = 2*(2*t*t*t-2*t-4) := by
  unfold F2
  repeat' apply And.intro
  all_goals grind

theorem alt_neighbor_differences (t : Int) :
    D2 (-1) (2*t-2) (3*t) = 2*(3*t+1) ∧
    D2 (-1) (2*t-1) (3*t) = 2 ∧
    D2 (-1) (2*t) (3*t) = 2*(-3*t-2) ∧
    D2 (-1) (2*t-1) (3*t+1) = 2*(2*t+2) ∧
    D2 (-1) (2*t) (3*t+1) = -2*t ∧
    D2 (-1) (2*t) (3*t+2) = 2*(t+2) ∧
    D2 (-1) (2*t+1) (3*t+2) = 2*(-2*t-2) := by
  unfold D2 F2
  repeat' apply And.intro
  all_goals grind

theorem mixed_neighbor_differences (t : Int) :
    D2 1 (2*t-2) (3*t) = 2*(2*t+4) ∧
    D2 1 (2*t-1) (3*t) = 2*(2-t) ∧
    D2 1 (2*t-1) (3*t+1) = 2*(t+4) ∧
    D2 1 (2*t) (3*t+1) = -4*t ∧
    D2 1 (2*t-1) (3*t+2) = 2*(3*t+6) ∧
    D2 1 (2*t) (3*t+2) = 6 ∧
    D2 1 (2*t+1) (3*t+2) = 2*(-3*t-3) := by
  unfold D2 F2
  repeat' apply And.intro
  all_goals grind

/-- Full bilinear cube-zero algebra exponent. -/
def Ffull (n ell : Int) : Int := (ell-n)*(n*n-(ell-n))-n*n

def Dfull (n ell : Int) : Int := Ffull (n+1) ell - Ffull n ell

theorem full_discrete_concavity (n ell : Int) (hn : ell ≤ 2*n)
    (h0 : 0 ≤ ell) : Dfull (n+1) ell < Dfull n ell := by
  unfold Dfull Ffull
  grind

theorem full_values (t : Int) :
    Ffull (2*t) (3*t) = 4*t*t*t-5*t*t ∧
    Ffull (2*t) (3*t+1) = 4*t*t*t-t*t-2*t-1 ∧
    Ffull (2*t+1) (3*t+2) = 4*t*t*t+3*t*t-t-1 := by
  unfold Ffull
  repeat' apply And.intro
  all_goals grind

theorem full_neighbor_differences (t : Int) :
    Dfull (2*t-1) (3*t) = t+1 ∧
    Dfull (2*t) (3*t) = -5*t-3 ∧
    Dfull (2*t-1) (3*t+1) = 5*t+2 ∧
    Dfull (2*t) (3*t+1) = -t ∧
    Dfull (2*t) (3*t+2) = 3*t+3 ∧
    Dfull (2*t+1) (3*t+2) = -3*t-3 := by
  unfold Dfull Ffull
  repeat' apply And.intro
  all_goals grind

#print axioms plus_near_exponent
#print axioms plus_far_exponent
#print axioms mixed_scalar_exponent
#print axioms tensor_small_dimension
#print axioms tensor_small_rank
#print axioms tensor_large_rank
#print axioms tensor_near_exponent
#print axioms tensor_far_exponent
#print axioms discrete_concavity
#print axioms alt_values
#print axioms mixed_values
#print axioms alt_neighbor_differences
#print axioms mixed_neighbor_differences

#print axioms full_discrete_concavity
#print axioms full_values
#print axioms full_neighbor_differences

end SharpOtherGrassmann58
