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
