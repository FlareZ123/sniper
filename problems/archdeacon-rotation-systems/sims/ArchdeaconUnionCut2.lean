import Std

namespace ArchdeaconUnionCut2

/-- Signed cut identity for four disjoint regions I,A,B,O. -/
theorem union_intersection (ia ib io ab ao bo : Int) :
    (ib+io+ab+ao)+(ia+io+ab+bo) =
    (io+ao+bo)+(ia+ib+io)+2*ab := by omega

/-- The trace and degree-disagreement terms combine to the cubic moment. -/
theorem degree_cube (x y : Int) :
    (x-y)*(x-y)+2*x*y = x*x+y*y := by grind

/-- Count a triangle and its outsiders according to their incident edges. -/
theorem triangle_outsiders (n a0 a1 a2 a3 d : Int)
    (h : a0+a1+a2+a3=n-3) (hd : d=6+a1+2*a2+3*a3) :
    2*d+2*a1=4*n-4*a0+2*a3 := by omega

/-- Every common-neighbor pair gives a diamond or a K4; six per K4. -/
theorem clique_discount (c t diamond k4 : Int)
    (h : c=3*t+2*diamond+12*k4) (hd : 0≤diamond) :
    3*(8*k4-c) ≤ -c-6*t := by omega

/-- The normalized rational bound is nondecreasing in s, proved without division. -/
theorem normalized_monotonicity (b s t : Int) (hs : s≤b) :
    3*b*((b+2*s)*(b+s)-2*((s+2*t)*(s+2*t)+3*t*t)) ≤
      (b+2*s)*((3*b)*(2*b)-2*((b+2*t)*(b+2*t)+3*t*t)) := by
  have hsq : 0≤(b-4*t)*(b-4*t)+12*t*t := by
    have h1 : 0≤(b-4*t)*(b-4*t) := by
      simpa [Int.pow_succ] using Int.sq_nonneg (b-4*t)
    have h2 : 0≤t*t := by
      simpa [Int.pow_succ] using Int.sq_nonneg t
    have h3 : 12*t*t=12*(t*t) := by grind
    rw [h3]
    omega
  have hnon := Int.mul_nonneg (by omega : 0≤b-s) hsq
  have he : (b+2*s)*((3*b)*(2*b)-2*((b+2*t)*(b+2*t)+3*t*t)) -
      3*b*((b+2*s)*(b+s)-2*((s+2*t)*(s+2*t)+3*t*t)) =
      (b-s)*((b-4*t)*(b-4*t)+12*t*t) := by grind
  omega

/-- For 0≤t≤b/7 the endpoint bound is at most 6b/7. -/
theorem six_sevenths (b t : Int) (hb : 0≤b) (ht : 7*t≤b) :
    7*(4*b*b+10*b*t-14*t*t) ≤ 36*b*b := by
  have hnon := Int.mul_nonneg (by omega : 0≤b-7*t) (by omega : 0≤4*b-7*t)
  have he : 36*b*b-7*(4*b*b+10*b*t-14*t*t)=2*((b-7*t)*(4*b-7*t)) := by grind
  omega

/-- If the direct wedge estimate fails, the triangle ratio is below 1/7. -/
theorem triangle_gate (b w t m : Int) (h : w+t+m≤b) (hm : 0≤m)
    (hw : 6*b<7*w) : 7*t≤b := by omega

/-- Three-color repair: the number of cross-color wedges is bounded by the square. -/
theorem color_wedge (a b : Int) : 4*a*b≤(a+b)*(a+b) := by
  have h : 0≤(a-b)*(a-b) := by
    simpa [Int.pow_succ] using Int.sq_nonneg (a-b)
  have he : (a+b)*(a+b)-4*a*b=(a-b)*(a-b) := by grind
  omega

/-- The light piece costs at most 89/39 per odd quartet, strictly below 33/14. -/
theorem sparse_threshold : (89 : Nat)*14 < 33*39 := by decide

#print axioms union_intersection
#print axioms degree_cube
#print axioms triangle_outsiders
#print axioms clique_discount
#print axioms normalized_monotonicity
#print axioms six_sevenths
#print axioms triangle_gate
#print axioms color_wedge
#print axioms sparse_threshold
end ArchdeaconUnionCut2
