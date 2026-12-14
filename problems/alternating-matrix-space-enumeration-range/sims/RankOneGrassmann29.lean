import Std

set_option warningAsError true
namespace RankOneGrassmann29

-- All exponents are differences from B=2*n-1-d*(n-2).
theorem near_small (n d s : Int) (hn : 10000 ≤ n) (hd : 3 ≤ d)
    (hdn : 2*d ≤ n) (hs : 2 ≤ s) (hs' : s ≤ 15) :
    -(d-2)*(s-1)*n+d*d+(2*s*s-1)*d+2 ≤ -n+32 := by
  have ss : s*s ≤ 225 := by
    have h := Int.mul_nonneg (show 0 ≤ 15-s by omega) (show 0 ≤ 15+s by omega)
    grind
  have hsn : n ≤ (s-1)*n := by
    have h := Int.mul_le_mul_of_nonneg_right (show 1 ≤ s-1 by omega) (show 0 ≤ n by omega)
    grind
  have h1 : d+2+2*s*s-(s-1)*n ≤ 0 := by grind
  have h2 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ d-3 by omega) h1
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ s-2 by omega) (show 6*(s+2)-n ≤ 0 by omega)
  have he : (-(d-2)*(s-1)*n+d*d+(2*s*s-1)*d+2)-(-n+32) =
      (d-3)*(d+2+2*s*s-(s-1)*n)+(s-2)*(6*(s+2)-n) := by grind
  omega

theorem far_small (n d : Int) (_hn : 10000 ≤ n) (hd : 3 ≤ d)
    (hdn : 2*d ≤ n) :
    (17-6*d)*n+d*d-d+1 ≤ -n+7 := by
  have h := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ d-3 by omega) (show d+2-6*n ≤ 0 by omega)
  have he : ((17-6*d)*n+d*d-d+1)-(-n+7) = (d-3)*(d+2-6*n) := by grind
  omega

theorem far_large (n d N : Int) (hn : 10000 ≤ n) (hd : n ≤ 2*d)
    (hN : 2*N = n*(n-1)) : 2*N-2*d+34*n+2-5*n*d ≤ -2*n := by
  have hmul := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ n by omega)
  have hnn := Int.mul_le_mul_of_nonneg_right hn (show 0 ≤ n by omega)
  have hn0 : 0 ≤ n := by omega
  grind

theorem near_large_no_shift (n d r s : Int) (hn : 10000 ≤ n)
    (hd : n ≤ 2*d) (hs : 2 ≤ s) (hs' : s ≤ 15)
    (hr : s*(n-2*s) ≤ r) (hr' : r ≤ s*n) :
    2*n*(s-1)+3*r+n+4-d*(r-n+2) ≤ -n := by
  have hsn := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ n-30 by omega)
  have hsr := Int.mul_le_mul_of_nonneg_left (show n-30 ≤ n-2*s by omega) (show 0 ≤ s by omega)
  have hrn : n ≤ 2*(r-n+2) := by grind
  have hd0 : 0 ≤ d := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hrn hd0
  have hm2 := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ n by omega)
  have hsmax := Int.mul_le_mul_of_nonneg_right hs' (show 0 ≤ n by omega)
  have hn2 := Int.mul_le_mul_of_nonneg_right hn (show 0 ≤ n by omega)
  grind

theorem near_large_shift (n d r s N : Int) (hn : 10000 ≤ n)
    (hs : 2 ≤ s) (hs' : s ≤ 15) (hr : s*(n-2*s) ≤ r) (hr' : r ≤ s*n)
    (hN : 2*N = n*(n-1)) (hmid : N-2*r < 2*d) :
    2*(2*n*(s-1)+3*r+n+4-d*(r-n+2))+r*r ≤ -2*n := by
  have hn0 : 0 ≤ n := by omega
  have hsmax := Int.mul_le_mul_of_nonneg_right hs' hn0
  have hsn := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ n-30 by omega)
  have hsr := Int.mul_le_mul_of_nonneg_left (show n-30 ≤ n-2*s by omega) (show 0 ≤ s by omega)
  have hr0 : 0 ≤ r := by grind
  have hrn : n ≤ 2*(r-n+2) := by grind
  have hrmax : r ≤ 15*n := by grind
  have hsq := Int.mul_le_mul_of_nonneg_right hrmax hr0
  have hsq2 := Int.mul_le_mul_of_nonneg_left hrmax (show 0 ≤ 15*n by omega)
  have hn2 := Int.mul_le_mul_of_nonneg_right hn hn0
  have hdmin : n*n ≤ 8*d := by grind
  have hd0 : 0 ≤ d := by grind
  have hm := Int.mul_le_mul_of_nonneg_left hrn hd0
  have hm2 := Int.mul_le_mul_of_nonneg_right hdmin hn0
  have hn3 := Int.mul_le_mul_of_nonneg_right hn (show 0 ≤ n*n by grind)
  grind

-- The one-large-column bound: loss is dr+k*(M-2*r-2*d)+2*k^2.
theorem dominant_column_loss (M d r k : Int) :
    d*(M-d)-((d-k)*(M-r-d+k)+k*(r-k)) = d*r+k*(M-2*r-2*d)+2*k*k := by grind

theorem no_shift_loss (M d r k : Int) (hk : 0 ≤ k) (hm : 2*d+2*r ≤ M) :
    d*r ≤ d*(M-d)-((d-k)*(M-r-d+k)+k*(r-k)) := by
  rw [dominant_column_loss]
  have h1 := Int.mul_nonneg hk (show 0 ≤ M-2*r-2*d by omega)
  have h2 := Int.mul_nonneg hk hk
  grind

theorem central_shift_loss (M d r k : Int) (hk : 0 ≤ k) (hm : 2*d ≤ M) :
    2*d*r-r*r ≤ 2*(d*(M-d)-((d-k)*(M-r-d+k)+k*(r-k))) := by
  rw [dominant_column_loss]
  have h1 := Int.mul_nonneg hk (show 0 ≤ M-2*d by omega)
  -- Avoid absolute values: a square is nonnegative by sign cases.
  have hs : 0 ≤ (2*k-r)*(2*k-r) := by
    by_cases h : 0 ≤ 2*k-r
    · exact Int.mul_nonneg h h
    · have h' : 2*k-r ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'
  grind

#print axioms near_small
#print axioms far_small
#print axioms far_large
#print axioms near_large_no_shift
#print axioms near_large_shift
#print axioms dominant_column_loss
#print axioms no_shift_loss
#print axioms central_shift_loss
end RankOneGrassmann29
