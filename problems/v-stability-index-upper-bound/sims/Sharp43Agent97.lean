import Std
namespace Agent97Sharp43

-- Homogenized polynomial version of the one-direction saving identity.
-- Here c=i+j, x=r-c-h, y=r-c-l, D=3*(c+x+y)-4*r.
theorem one_side_identity (r i j h l : Int) :
  let c := i+j
  let x := r-c-h
  let y := r-c-l
  let D := 3*(c+x+y)-4*r
  3*y*(j*(x-i)-i*l)-j*(r-i)*D =
    j*(r*(r-i)-3*c*(r-c))+3*j*j*h+3*l*(j*(c+h)-i*y) := by
  dsimp
  grind

-- A large corner side supplies a nonnegative baseline.
theorem large_side_baseline (r i j : Int) (hr : 0 <= r)
    (hj : r <= 3*j) : 0 <= r*(r-i)-3*(i+j)*(r-i-j) := by
  have h := Int.mul_nonneg hr (show 0 <= 3*j-r by omega)
  have hs : 0 <= (3*(i+j)-2*r)*(3*(i+j)-2*r) := by
    by_cases hz : 0 <= 3*(i+j)-2*r
    · exact Int.mul_nonneg hz hz
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

-- A small opposite corner side also suffices.
theorem small_side_baseline (r i c : Int) (hr : 0 <= r)
    (hi : 4*i <= r) : 0 <= r*(r-i)-3*c*(r-c) := by
  have h := Int.mul_nonneg hr (show 0 <= r-4*i by omega)
  have hs : 0 <= (2*c-r)*(2*c-r) := by
    by_cases hz : 0 <= 2*c-r
    · exact Int.mul_nonneg hz hz
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

-- The coefficient of the unused vertical room is nonnegative when a
-- multi-step strip extension fails: i*y <= 2*j*h and h <= c.
theorem failed_strip_coefficient (i j c h y : Int) (hj : 0 <= j)
    (hh : h <= c) (hy : i*y <= 2*j*h) : 0 <= j*(c+h)-i*y := by
  have h1 := Int.mul_le_mul_of_nonneg_left hh hj
  grind

-- Positivity of the coefficient for a large side, using the square bound.
theorem large_side_coefficient (r i j x y : Int) (hr : 0 <= r)
    (hi : 0 <= i) (hj : 0 <= j) (hjlarge : r <= 3*j)
    (hx : x <= r-i-j) (hy : y <= r-i-j) : 0 <= j*(r-x)-i*y := by
  have h1 := Int.mul_le_mul_of_nonneg_left hx hj
  have h2 := Int.mul_le_mul_of_nonneg_left hy hi
  have h3 := Int.mul_le_mul_of_nonneg_left hjlarge hr
  have hs : 0 <= (2*(i+j)-r)*(2*(i+j)-r) := by
    by_cases hz : 0 <= 2*(i+j)-r
    · exact Int.mul_nonneg hz hz
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h4 : 4*(i+j)*(r-i-j) <= r*r := by grind
  have h5 : 0 <= j*r := Int.mul_nonneg hj hr
  have h6 : (i+j)*(r-i-j) <= j*r := by grind
  grind

-- Reciprocal argument with common denominator D: when the two cutoff
-- bounds have the same upper cap t, the simultaneous envelope fits t.
theorem reciprocal_bound (i j t x y p q D : Int)
    (hz : 0 < i*(t-y)+j*(t-x)) (hp : 0 < p) (hq : 0 < q)
    (hx : x <= t) (hy : y <= t)
    (ha : i*p*t <= D*(i*(t-y)+j*(t-x)))
    (hb : j*q*t <= D*(i*(t-y)+j*(t-x))) :
    D*(p*x+q*y) <= t*(D*(p+q)-p*q) := by
  have hqa := Int.mul_le_mul_of_nonneg_right ha (Int.mul_nonneg (show 0 <= q by omega) (show 0 <= t-y by omega))
  have hpb := Int.mul_le_mul_of_nonneg_right hb (Int.mul_nonneg (show 0 <= p by omega) (show 0 <= t-x by omega))
  have h : (i*(t-y)+j*(t-x))*(p*q*t) <= (i*(t-y)+j*(t-x))*(D*(q*(t-y)+p*(t-x))) := by grind
  have h1 := Int.le_of_mul_le_mul_left h hz
  grind

-- Inductive step of the extended unsigned strip: subtract k copies of
-- the first corner to obtain a signed relation within the forbidden box.
theorem strip_indices (a i j k u v b y : Int)
    (hi : 0 < i) (hj : 0 < j) (hk : 0 < k) (hai : i <= a)
    (hu1 : a+(k-1)*i < u) (hu2 : u <= a+k*i)
    (hv1 : 0 < v) (hv2 : v < j) (hky : k*j <= y) (hyb : y <= b) :
    0 < u-k*i ∧ u-k*i <= a ∧ 0 < k*j-v ∧ k*j-v < y ∧ k*j-v <= b := by
  have hkj := Int.mul_le_mul_of_nonneg_right (show 1 <= k by omega) (show 0 <= j by omega)
  grind

#print axioms one_side_identity
#print axioms large_side_baseline
#print axioms small_side_baseline
#print axioms failed_strip_coefficient
#print axioms large_side_coefficient
#print axioms reciprocal_bound
#print axioms strip_indices
end Agent97Sharp43
