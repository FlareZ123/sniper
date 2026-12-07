import Lean
import Std

namespace QuadQuantile5

-- The rational scalar core of the analytic real-power quantile proof.
-- No claim is made that this formalizes real integration or the geometry.

def defect (u v C r : Rat) : Rat := (u-v)*(u*(C-r)-v*(C-1))

theorem defect_expand (u v C r : Rat) :
    defect u v C r = (u-v)*(u-v)*(C-1)+u*(u-v)*(1-r) := by
  unfold defect
  grind

theorem swap_defect (u v C r Cr rr : Rat) (_hr : 0 < r)
    (hc : r*Cr=C) (hrr : r*rr=1) :
    r*defect v u Cr rr = defect u v C r := by
  unfold defect
  grind

-- If the signed term is negative and u<v, then r<1.
theorem bad_order (u v C r : Rat) (hu : 0 < u) (huv : u < v)
    (hC : 1 <= C) (hD : defect u v C r < 0) : r < 1 := by
  by_cases hn : r < 1
  · exact hn
  · have hr : 1 <= r := by grind
    have h1 := Rat.mul_nonneg (show 0 <= v-u by grind) (show 0 <= v-u by grind)
    have h2 := Rat.mul_nonneg h1 (show 0 <= C-1 by grind)
    have h3 := Rat.mul_nonneg (show 0 <= u by grind) (show 0 <= v-u by grind)
    have h4 := Rat.mul_nonneg h3 (show 0 <= r-1 by grind)
    have h := defect_expand u v C r
    grind

-- The potentially negative cross term is no worse than -uv(1-r).
theorem bad_lower (u v C r : Rat) (hu : 0 < u) (huv : u < v)
    (hC : 1 <= C) (hr : r < 1) : -u*v*(1-r) <= defect u v C r := by
  have h1 := Rat.mul_nonneg (show 0 <= v-u by grind) (show 0 <= v-u by grind)
  have h2 := Rat.mul_nonneg h1 (show 0 <= C-1 by grind)
  have h3 := Rat.mul_nonneg (Rat.le_of_lt hu) (Rat.le_of_lt hu)
  have h4 := Rat.mul_nonneg h3 (show 0 <= 1-r by grind)
  have h := defect_expand u v C r
  grind

-- Negative defect gives the tangent line a negative intercept.
-- L = u/(v*r) is dX/dY, where X=C-1 and Y=C-r.
theorem negative_intercept (u v C r L : Rat)
    (hu : 0 < u) (huv : u < v) (hr : 0 < r) (hr1 : r < 1)
    (hC : 1 <= C) (hD : defect u v C r < 0)
    (hL : L*v*r=u) : C-1 < L*(C-r) := by
  have hd : 0 < u*(C-r)-v*(C-1) := by
    by_cases hn : 0 < u*(C-r)-v*(C-1)
    · exact hn
    · have hh : 0 <= (v-u)*(-(u*(C-r)-v*(C-1))) :=
        Rat.mul_nonneg (show 0 <= v-u by grind) (show 0 <= -(u*(C-r)-v*(C-1)) by grind)
      unfold defect at hD
      grind
  have hv : 0 < v := by grind
  have hvr := Rat.mul_pos hv hr
  have hY : 0 < C-r := by grind
  have hLpos : 0 < L := by
    by_cases hn : 0 < L
    · exact hn
    · have h := Rat.mul_nonneg (show 0 <= -L by grind) (Rat.le_of_lt hvr)
      grind
  have hgap := Rat.mul_pos (Rat.mul_pos hv (show 0 < 1-r by grind)) (show 0 < L*(C-r) by exact Rat.mul_pos hLpos hY)
  have he : v*(L*(C-r)-(C-1)) =
      (u*(C-r)-v*(C-1))+v*(1-r)*(L*(C-r)) := by grind
  by_cases hn : C-1 < L*(C-r)
  · exact hn
  · have h := Rat.mul_nonneg (Rat.le_of_lt hv) (show 0 <= C-1-L*(C-r) by grind)
    grind

-- The scalar bound H(v)<=2H(u) follows from the decreasing past
-- and a future term between its unweighted value and twice that value.
theorem kernel_factor_two (pu pv fu fv base : Rat)
    (hp : pv <= pu) (hpu : 0 <= pu) (hbase : base <= fu)
    (hfv : fv <= 2*base) : pv+fv <= 2*(pu+fu) := by grind

-- If mean X / mean Y is below the instantaneous tangent slope, the
-- integrated deviation ratio B/A is at most two.
theorem deviation_ratio (a b kx ky hx hy : Rat)
    (_ha : 0 < a) (_hkx : 0 < kx) (hky : 0 < ky) (hhx : 0 < hx)
    (hkyx : ky <= kx) (hh : hy <= 2*hx)
    (hA : a=kx*hx) (hB : b=ky*hy) : b <= 2*a := by
  have p := Rat.mul_nonneg (Rat.le_of_lt hky) (show 0 <= 2*hx-hy by grind)
  have q := Rat.mul_nonneg (show 0 <= kx-ky by grind) (show 0 <= 2*hx by grind)
  grind

-- Integration-by-parts polynomial in the angular coordinate.
theorem angular_identity (A B t : Rat) :
    (A+(B-A)*t) - (A+2*(B-2*A)*t-3*(B-A)*t*t) =
      t*((3*A-B)*(1-t)+2*B*t) := by grind

-- This implies a positive uniform lower bound even as one of the
-- original side height slopes tends to zero.
theorem angular_lower (A B m t : Rat)
    (hm : 0 <= m) (hmA : m <= A) (hmB : m <= B)
    (hBA : B <= 2*A) (ht : 0 <= t) (ht1 : t <= 1) :
    t*m <= t*((3*A-B)*(1-t)+2*B*t) := by
  have p := Rat.mul_nonneg (show 0 <= 3*A-B-m by grind) (show 0 <= 1-t by grind)
  have q := Rat.mul_nonneg (show 0 <= 2*B-m by grind) ht
  have h := Rat.mul_nonneg ht (show 0 <= (3*A-B)*(1-t)+2*B*t-m by grind)
  grind

#print axioms defect_expand
#print axioms swap_defect
#print axioms bad_order
#print axioms bad_lower
#print axioms negative_intercept
#print axioms kernel_factor_two
#print axioms deviation_ratio
#print axioms angular_identity
#print axioms angular_lower
end QuadQuantile5
