import Std
namespace TerminalSwitch42

-- The three scalar identities for the empty terminal switch (same-side tail).
theorem c_determinant (a b c d alpha y z : Rat) (h : a*d-b*c=1) :
    (alpha*b*b+d*d)*(alpha*a*a+c*c-y-z) - (-1-alpha*a*b-c*d)^2 =
    alpha-1-2*alpha*a*b-2*c*d-(y+z)*(alpha*b*b+d*d) := by grind

theorem adj_q1 (a b c d alpha y z : Rat) (h : a*d-b*c=1) :
    -b*((alpha*a*a+c*c-y-z)+y*(1+alpha*a*b+c*d)) +
      a*((1+alpha*a*b+c*d)+y*(alpha*b*b+d*d)) =
    a+b*z+c+y*d := by grind

theorem adj_Q (a b c d alpha y : Rat) :
    1+alpha*a*b+c*d+y*(alpha*b*b+d*d) =
    1+alpha*b*(a+y*b)+d*(c+y*d) := by grind

theorem det_adj_difference (a b c d alpha y z : Rat) :
    (1+2*alpha*a*b+2*c*d-alpha+(y+z)*(alpha*b*b+d*d)) -
      (1+alpha*b*(a+y*b)+d*(c+y*d)) =
    c*d+alpha*(a*b-1)+z*(alpha*b*b+d*d) := by grind

theorem det_adj_nonnegative (a b c d alpha z : Rat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hal : 0 ≤ alpha) (hz : 0 ≤ z) :
    0 ≤ c*d+alpha*(a*b-1)+z*(alpha*b*b+d*d) := by
  have hab : 1 ≤ a*b := by
    have h := Rat.mul_le_mul_of_nonneg_right ha (show 0 ≤ b by grind)
    grind
  have h1 := Rat.mul_nonneg hc hd
  have h2 := Rat.mul_nonneg hal (show 0 ≤ a*b-1 by grind)
  have h3 := Rat.mul_nonneg hal (show 0 ≤ b by grind)
  have h4 := Rat.mul_nonneg h3 (show 0 ≤ b by grind)
  have h5 := Rat.mul_nonneg hd hd
  have h6 := Rat.mul_nonneg hz (show 0 ≤ alpha*b*b+d*d by grind)
  grind

-- Complete positivity argument for the decisive cross numerator.
-- W=a+G, H=a+b*z, U=b*(a+y*b), Z=c+y*d.
theorem positive_remainder (W H U Z d alpha k : Rat)
    (hH : 1 ≤ H) (hWH : H ≤ W) (hU : 1 ≤ U) (hZ : 0 ≤ Z)
    (hd : 0 ≤ d) (hal : 0 ≤ alpha) (hka : k ≤ alpha) (hkd : k ≤ d) :
    0 < W*(1+alpha*U+d*Z)-k*(H+Z) := by
  have hW : 0 < W := by grind
  have h1 := Rat.mul_nonneg hal (show 0 ≤ W by grind)
  have h2 := Rat.mul_nonneg h1 (show 0 ≤ U-1 by grind)
  have h3 := Rat.mul_nonneg hal (show 0 ≤ W-H by grind)
  have h4 := Rat.mul_nonneg (show 0 ≤ alpha-k by grind) (show 0 ≤ H by grind)
  have h5 := Rat.mul_nonneg hd (show 0 ≤ W-1 by grind)
  have h6 := Rat.mul_nonneg (show 0 ≤ d*(W-1)+(d-k) by grind) hZ
  have he : W*(1+alpha*U+d*Z)-k*(H+Z) =
      W+alpha*W*(U-1)+alpha*(W-H)+(alpha-k)*H+(d*(W-1)+(d-k))*Z := by grind
  grind

theorem positive_cross (b F delta W HQ k H1 : Rat)
    (hb : 0 < b) (hF : 0 ≤ F) (hd : 0 ≤ delta)
    (h : 0 < W*HQ-k*H1) :
    0 < b*(delta*F+W*HQ-k*H1) := by
  have hf := Rat.mul_nonneg hd hF
  exact Rat.mul_pos hb (by grind)

-- Same-side terminal R-only, zero b-block: determinant is strictly positive.
theorem r_only_det (a b u v t : Rat) :
    (-b*u-1)*(-a*v-t-t*t)-(b*v-t)*(a*u-2-t) =
    b*u*t*(t+1)+a*v+b*v*(t+2)+t*(a*u-1) := by grind

theorem r_only_positive (a b u v t : Rat)
    (ha : 1 ≤ a) (hb : 0 < b) (hu : 1 ≤ u)
    (hv : 0 ≤ v) (ht : 0 < t) :
    0 < b*u*t*(t+1)+a*v+b*v*(t+2)+t*(a*u-1) := by
  have h1 := Rat.mul_pos hb (show 0 < u by grind)
  have h2 := Rat.mul_pos h1 ht
  have h3 := Rat.mul_pos h2 (show 0 < t+1 by grind)
  have h4 := Rat.mul_nonneg (show 0 ≤ a by grind) hv
  have h5 := Rat.mul_nonneg (show 0 ≤ b by grind) hv
  have h6 := Rat.mul_nonneg h5 (show 0 ≤ t+2 by grind)
  have hau : 1 ≤ a*u := by
    have h := Rat.mul_le_mul_of_nonneg_right ha (show 0 ≤ u by grind)
    grind
  have h7 := Rat.mul_nonneg (show 0 ≤ t by grind) (show 0 ≤ a*u-1 by grind)
  grind

-- Opposed D-only, the P coefficient of the putative radical row.
theorem d_only_coef (b u t : Rat) (hb : 0 < b) (hu : 0 < u) (ht : 0 < t) :
    -b*u+t*(t-1)/2-t*t < 0 := by
  have h1 := Rat.mul_pos hb hu
  have h2 := Rat.mul_pos ht (show 0 < t+1 by grind)
  have he : -b*u+t*(t-1)/2-t*t = -b*u-t*(t+1)/2 := by grind
  grind

-- Sum of a prefix and suffix: the omitted-tail square telescope.
theorem prefix_square_cancel (xs ys : List Rat) :
    (ys.map fun x => x*x).sum - ((xs++ys).map fun x => x*x).sum =
    -(xs.map fun x => x*x).sum := by
  simp [List.map_append, List.sum_append]
  grind

-- R-only, all preceding group-a updates: the two count equations cannot coexist.
theorem one_side_counts (ell m t x y delta e : Nat)
    (ht : 0 < t) (he : e ≤ 1) (hm : m=0 → delta=0)
    (hE : x+y+delta+e=1) (hV : m+x+y=e*(ell+m+t)) : False := by
  have cases : e=0 ∨ e=1 := by omega
  rcases cases with h | h <;> simp [h] at hE hV
  · have hm0 : m=0 := by omega
    have hd := hm hm0
    omega
  · omega

-- Opposed D-only, zero b-block: the prefix sum and its next endpoint are independent.
theorem prefix_det (t : Rat) (ht : 0 < t) :
    0 < t*t-t*(t-1)/2 := by
  have h := Rat.mul_pos ht (show 0 < t+1 by grind)
  grind

#print axioms c_determinant
#print axioms adj_q1
#print axioms adj_Q
#print axioms det_adj_difference
#print axioms det_adj_nonnegative
#print axioms positive_remainder
#print axioms positive_cross
#print axioms r_only_det
#print axioms r_only_positive
#print axioms d_only_coef
#print axioms prefix_square_cancel
#print axioms one_side_counts
#print axioms prefix_det
end TerminalSwitch42
