import Std

/-! Exact integer identities and scaled-valuation arithmetic for the
    2-adic rhombus-calculus obstruction. The valued-field and real
    geometry bridges are proved in the accompanying manuscript. -/

theorem chord_trace_identity (w u : Int) :
    (w-1)^2*u - (u-1)^2*w = (w-u)*(w*u-1) := by grind

theorem two_factor_identity (w u : Int) :
    (w*u-1)-u*(w-u) = u^2-1 := by grind

theorem square_factor (b m : Int) : b^2-m^2 = (b-m)*(b+m) := by grind

theorem chebyshev_derivative_step (n : Int) :
    2 + 2*(n+1)^2 - n^2 = (n+2)^2 := by grind

theorem chebyshev_constant_step : (2:Int)*2-2 = 2 := by decide

-- All finite valuations are scaled by an arbitrary positive ramification e.
theorem same_below_threshold (x y h : Int) (hs : x+y >= 2*h)
    (hx : x < h -> x=y) (hy : y < h -> x=y) : x>=h /\ y>=h := by omega

theorem pole_odd_coset_threshold (e p x y : Int) (_he : e>0) (_hp : p<0)
    (hs : x+y >= 4*e-2*p)
    (hx : x<2*e-p -> x=y) (hy : y<2*e-p -> x=y) :
    x>=2*e-p /\ y>=2*e-p := by omega

theorem pole_even_subgroup (e p b w : Int) (he : e>0) (hp : p<0)
    (h : 2*w=2*e+2*b-2*p) : (b>=e) ↔ (w>=2*e-p) := by constructor <;> omega

theorem integral_fiber (e p b w : Int) (hp0 : p>=0) (hp1 : p<e)
    (h : 2*w=2*e+2*b-2*p) : (b>=0) ↔ (w>=e-p) := by constructor <;> omega

theorem inverse_odd_threshold (e p x y b : Int)
    (hx : x>=2*e-p) (hy : y>=2*e-p)
    (hb : x+y=2*e-2*p+b) : b>=2*e := by omega

theorem target_root_not_integer_mod_two (e a b : Int) (he:e>0)
    (ha : a+b=e) (h1 : a<e -> a=b) (h2 : b<e -> a=b) :
    a<e /\ b<e := by omega

theorem suspension_pole_forces_positive (e p m t : Int)
    (he : e>0) (hp:p<0) (hm:m>0) (h : m*t=2*p) : t<0 := by
  by_cases ht : t < 0
  · exact ht
  · have ht0 : 0<=t := by omega
    have hmt : 0<=m*t := Int.mul_nonneg (by omega) ht0
    omega

theorem pole_apex_small_T (e p t : Int) (_he:e>0) (hp:p<0)
    (ht:t=2*e-2*p) : t>2*e := by omega

#print axioms chord_trace_identity
#print axioms two_factor_identity
#print axioms square_factor
#print axioms chebyshev_derivative_step
#print axioms chebyshev_constant_step
#print axioms same_below_threshold
#print axioms pole_odd_coset_threshold
#print axioms pole_even_subgroup
#print axioms integral_fiber
#print axioms inverse_odd_threshold
#print axioms target_root_not_integer_mod_two
#print axioms suspension_pole_forces_positive
#print axioms pole_apex_small_T
