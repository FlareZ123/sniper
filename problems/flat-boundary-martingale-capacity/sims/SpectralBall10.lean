import Std
set_option maxHeartbeats 1000000

-- Angular separation after y=(1+z)/2. Denominators cleared by (1-y).
theorem angular_ground (n t y : Rat) :
    let s := 1-t
    (1-y)*(-2*s*(s-1)*(1-y)+4*s*t*y+s*(2*n*y-n-1)+1-2*n*y)
      -2*t*(t-1)*y*y-t*y*(2*n*y-n-1)+t*(2*t+n-3)
      = n*(2*t-1)*(1-y) := by
  dsimp
  grind

theorem drift_shift (a b r : Rat) :
    2*(b+1-a*r)+2+4*r = 2*((b+1)+1-(a-2)*r) := by
  grind

theorem hardy_endpoint (a r : Rat) :
    let s := (a+1)/2
    2*s*(a+1-s)*r = 2*s*s*r := by
  dsimp
  grind

theorem hardy_interpolation (s b r : Rat)
    (hs : s <= 0) (hb : -s <= b+1) :
    2*s*s*(1+r) <= 2*s*(s*r-(b+1)) := by
  have hs' : 0 <= -s := by grind
  have hb' : 0 <= b+1+s := by grind
  have h := Rat.mul_nonneg hs' hb'
  grind

theorem axial_shift (n : Rat) :
    let a := (n+1)/2;
    -n+2*a+2*(a-2) = n-2 := by
  dsimp
  grind

theorem critical_threshold (n : Rat) :
    n-2+(n-5)*(n-5)/8 = 1+(n-1)*(n-1)/8 := by
  grind

theorem intermediate_gap (n : Rat) :
    n-3+(n-5)*(n-5)/8 = (n-1)*(n-1)/8 := by
  grind

theorem quadratic_eigen (a r : Rat) :
    -2*r*(1+r)*(2*(a-2)) - 2*(a-1-a*r)*(2*(a-2)*r-2*a)
      = (4*a-4)*((a-2)*r*r-2*a*r+a) := by
  grind

theorem transverse_shift (n : Rat) :
    2*((n-1)/2) = n-1 := by
  grind

theorem small_dim_threshold : ([
    (2-2+(2-5)*(2-5)/8 : Rat),
    (3-2+(3-5)*(3-5)/8 : Rat),
    (4-2+(4-5)*(4-5)/8 : Rat),
    (5-2+(5-5)*(5-5)/8 : Rat)] : List Rat)
    = [9/8, 3/2, 17/8, 3] := by grind

theorem finite_comparison :
    (9/8 : Rat) <= 2 ∧ (3/2 : Rat) <= 2 ∧ (17/8 : Rat) <= 3 ∧ (3 : Rat) <= 4 := by grind

theorem large_comparison (n k : Rat) (hn : 2 <= n) (hk : 2 <= k) :
    n-2 <= n*(k-1) := by
  have hn' : 0 <= n := by grind
  have hk' : 0 <= k-2 := by grind
  have h := Rat.mul_nonneg hn' hk'
  grind

#print axioms angular_ground
#print axioms drift_shift
#print axioms hardy_endpoint
#print axioms hardy_interpolation
#print axioms axial_shift
#print axioms critical_threshold
#print axioms intermediate_gap
#print axioms quadratic_eigen
#print axioms transverse_shift
#print axioms small_dim_threshold
#print axioms finite_comparison
#print axioms large_comparison
