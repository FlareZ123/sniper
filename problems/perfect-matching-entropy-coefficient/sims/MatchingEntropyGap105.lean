import Std

/- Arithmetic cores of the entropy barrier proof.  The analytic entropy,
   covariance, and graph/polytope arguments are in the manuscript. -/

theorem simplex_curvature_numerator (q c d : Rat) :
    -(1-q)*(d-2+q)+(c-1)*q*(d-2+q)+c*q*(1-q)
       = (c*(d-1)-1)*q-(d-2) := by grind

theorem trace_at_six (d e r : Rat) (hd : d = e-r) :
    d-e+3+(3/2 : Rat)*2 = 6-r := by grind

theorem trace_large (m c r : Rat) (hm : m >= 4)
    (hc : c >= 541/366) (hr : r <= 2*m) :
    m-r+c*(m-1) > 0 := by
  have h1 : (c-541/366)*(m-1) >= 0 := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem degree_two_tight_cut (x y z : Rat) (hxy : x+y=1) (hz : z >= 0)
    (ht : x+y+z <= 1) : z=0 ∧ 3-2*(x+y+z)=1 := by grind

theorem root_complement_trace (a b : Rat) (ha : a=1) (hb : b=2) :
    -a - (-b) = 1 := by grind

theorem star_barrier_trace (d : Rat) (hd : d >= 3) :
    -(2:Rat) + (d-1) >= 0 := by grind

theorem star_barrier_bounds (Bint Br G r : Rat)
    (hi : Bint>=0) (hr : Br>=0) (hbr : Br<=Bint)
    (hlo : G >= (2-r)*(2*Bint+Br)) (hhi : G <= 2*Bint+Br)
    (hc : r<=2) : 2*(2-r)*Bint<=G ∧ G<=3*Bint := by
  have h : (2-r)*Br >= 0 := Rat.mul_nonneg (by grind) hr
  grind

theorem barrier_from_boundary (D B G c3 c5 : Rat)
    (hB : B>=0) (hc3 : c3<=3/2) (hc5 : c5<=2)
    (hD : D + ((3/2-c3)/3)*G <= 0)
    (hG : G >= 2*(2-c5)*B) :
    D <= -((2/3)*(3/2-c3)*(2-c5))*B := by
  have h : ((3/2-c3)/3)*(G-2*(2-c5)*B) >= 0 := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Exact integer power checks certifying the logarithm bounds:
-- c_3 < 42/31 iff 3^31*2^84 < 3^84.
-- c_5 < 110/61 iff 5^61*4^440 < 5^440.
theorem c3_upper_pow : (3:Nat)^31*2^84 < 3^84 := by decide
theorem c3_lower_pow : (3:Nat)^3*2^8 > 3^8 := by decide
theorem c5_upper_pow : (5:Nat)^61*4^440 < 5^440 := by decide

theorem rational_gap : (3/2:Rat)-(2/3)*(3/2-42/31)*(2-110/61) < 1481/1000 := by grind

theorem barrier_rational_comparison (a b : Rat)
    (ha : a <= 42/31) (hb : b <= 110/61) :
    (3/2:Rat)-(2/3)*(3/2-a)*(2-b) <= (3/2:Rat)-(2/3)*(3/2-42/31)*(2-110/61) := by
  have h1 : (3/2-a)*(110/61-b) >= 0 := Rat.mul_nonneg (by grind) (by grind)
  have h2 : (42/31-a)*(2-110/61) >= 0 := Rat.mul_nonneg (by grind) (by grind)
  grind


-- At six vertices F <= 3 H and F_r <= H by the vertex-star entropies.
theorem barrier_entropy_upper (F H Fr B Br G D0 : Rat)
    (hF : F <= 3*H) (hFr : Fr <= H) (hBr : Br<=B)
    (hD : D0=F-H) (hG : G=4*B+2*Br-2*F+Fr) :
    G <= 6*B-(5/2)*D0 := by grind

theorem boundary_rational (D0 B G : Rat) (hD : D0 <= (42/31)*B)
    (hG : G <= 6*B-(5/2)*D0) :
    D0-(3/2)*B+G/18 <= 0 := by grind

theorem final_rational_gap (D0 B G : Rat)
    (hD : D0-(3/2)*B+G/18 <= 0)
    (hG : G >= 2*(2-110/61)*B) : D0 <= (541/366)*B := by grind

theorem rational_bound_order : (4/3:Rat)<541/366 ∧ (541/366:Rat)<1481/1000 := by grind

#print axioms simplex_curvature_numerator
#print axioms trace_at_six
#print axioms trace_large
#print axioms degree_two_tight_cut
#print axioms root_complement_trace
#print axioms star_barrier_trace
#print axioms star_barrier_bounds
#print axioms barrier_from_boundary
#print axioms c3_upper_pow
#print axioms c3_lower_pow
#print axioms c5_upper_pow
#print axioms rational_gap
#print axioms barrier_rational_comparison

#print axioms barrier_entropy_upper
#print axioms boundary_rational
#print axioms final_rational_gap
#print axioms rational_bound_order
