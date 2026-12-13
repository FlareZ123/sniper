import Std

theorem cappedFiber_cardinality (q d e y u v : Int)
    (h : e = q*d-u-v) (hmin : y <= e+1) : u+v-1 <= q*d-y := by
  omega

theorem cappedFiber_class_sum (k e N y : Int)
    (hk : 1 <= k) (hN : e+1 <= N)
    (h : y <= e+1+(k-1)*(e+1-N)) : y <= e+1 := by
  have h1 : 0 <= k-1 := by omega
  have h2 : e+1-N <= 0 := by omega
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  omega

theorem cappedFiber_singleton_density (q e sa sb : Int)
    (ha : q-e <= sa) (hb : q-e <= sb) (hs : sa+sb <= e) : 2*q <= 3*e := by
  omega

theorem cappedFiber_maxima_overflow (q e y sa sb : Int)
    (he : e < q) (hy : e+1 < y)
    (ha : q-e <= sa) (hb : q-e <= sb)
    (h : 2*y-q+sa+sb <= e) : False := by
  omega

theorem cappedFiber_two_high_steps (q e y xa xb : Int)
    (hy : e+1 < y) (hs : 2*q <= 3*e)
    (h1 : 2*q-e <= xa+xb)
    (h2 : xa <= 2*(q-y)) (h3 : xb <= 2*(q-y)) : False := by
  omega

theorem cappedFiber_one_side_density (q e sa sb : Int)
    (ha : 0 <= sa) (hb : q-e <= sb) (hs : sa+sb <= e) : q <= 2*e := by
  omega

theorem cappedFiber_one_side_overflow (q e y sa sb : Int)
    (hy : e+1 < y) (ha : 0 <= sa) (hb : q-e <= sb)
    (h : 2*y-q+sa+sb <= e) : False := by
  omega

theorem cappedFiber_one_side_high_steps (q e y ea eb ha : Int)
    (hy : e+1 < y) (he : ea+eb=e) (hb : q-e <= eb)
    (h1 : q-ea <= ha) (h2 : ha <= 2*(q-y)) : False := by
  omega

#print axioms cappedFiber_cardinality
#print axioms cappedFiber_class_sum
#print axioms cappedFiber_singleton_density
#print axioms cappedFiber_maxima_overflow
#print axioms cappedFiber_two_high_steps
#print axioms cappedFiber_one_side_density
#print axioms cappedFiber_one_side_overflow
#print axioms cappedFiber_one_side_high_steps

-- Kneser subgroup index dichotomy for a small cross-difference.
theorem cappedFiber_small_cross_index3 (q f h z : Int)
    (hq : q=3*h) (hf : h<=f) (hz : z<=2*h) : 2*z<=q+f := by
  omega

theorem cappedFiber_small_cross_index4 (q f h z : Int)
    (hf : 2*f<=q) (hh : 4*h<=q) (hz : z<=f+h) : 2*z<=q+f := by
  omega

theorem cappedFiber_dense_high_connected (q L e ha hb x y : Int)
    (hL : e+1<L) (h : 2*q-e<=ha+hb) (hxy : x+y=ha+hb)
    (hx : 2*x<=2*q-L) (hy : 2*y<=2*q-L) : False := by
  omega

theorem cappedFiber_two_overlap_levels (L e r : Int)
    (hL : 0<=L) (hr : 2<=r) (he : 2*e>=r*L) (h : e+1<L) : False := by
  have h0 : 0<=r-2 := by omega
  have h1 := Int.mul_nonneg h0 hL
  rw [Int.sub_mul] at h1
  omega

theorem cappedFiber_single_overlap_slack (q L e ha hb fa fb : Int)
    (hL : e+1<L) (hf : fa+fb=e-q+ha+hb)
    (h : 2*(ha+hb)<=2*q-L) :
    2*(fa+fb)<L := by omega

theorem cappedFiber_max_class_unique (q L e ha hb fa fb mb : Int)
    (hL : e+1<L) (hf : fa+fb=e-q+ha+hb) (hfa : 0<=fa)
    (hmb : q-fb<=hb+mb) (h : ha+2*hb+mb<=2*q-L) : False := by
  omega

theorem cappedFiber_two_max_steps (L fa fb ya yb : Int)
    (hf : 2*(fa+fb)<L) (hL : 0<=L) (h : ya+yb=L)
    (ha : ya<=fa) (hb : yb<=fb) : False := by omega

#print axioms cappedFiber_small_cross_index3
#print axioms cappedFiber_small_cross_index4
#print axioms cappedFiber_dense_high_connected
#print axioms cappedFiber_two_overlap_levels
#print axioms cappedFiber_single_overlap_slack
#print axioms cappedFiber_max_class_unique
#print axioms cappedFiber_two_max_steps
