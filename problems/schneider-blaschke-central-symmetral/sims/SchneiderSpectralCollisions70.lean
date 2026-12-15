import Std

/-! Exact ordered-ring checks for Agent70's antipodal spectral collisions.
The eigenframe and characteristic-class topology is proved in prose. -/
namespace SchneiderSpectralCollisions70
open Std Lean.Grind
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem critical_shift (x y z c d : R) (h : x*y+x*z+y*z = -d)
    (hc : c^2=d) :
    (x+c)*(y+c)*(z+c) = (x-c)*(y-c)*(z-c) := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem middle_factor (x y z d : R) (h : x*y+x*z+y*z = -d) :
    x*y*z+d*(x+y+z)=(d-y^2)*(x+z) := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem repeated_critical_square (s t d : R) (h : 2*s*t=s^2+d) :
    2*s*(s^2*t+d*(t-2*s))=(s^2-d)^2 := by grind

theorem repeated_critical_nonnegative (s t d : R) (hs : 0<s)
    (h : 2*s*t=s^2+d) : 0<=s^2*t+d*(t-2*s) := by
  have hsq2 := OrderedRing.sq_nonneg (a := s^2-d)
  have heq := repeated_critical_square s t d h
  by_cases hn : 0<=s^2*t+d*(t-2*s)
  · exact hn
  · have hp : 0<2*s := by grind
    have hn2 : 0< -(s^2*t+d*(t-2*s)) := by grind
    have hm := OrderedRing.mul_pos hp hn2
    have heq2 : 2*s* -(s^2*t+d*(t-2*s)) = -((s^2-d)^2) := calc
      _ = -(2*s*(s^2*t+d*(t-2*s))) := by grind
      _ = _ := by rw [heq]
    rw [heq2] at hm
    grind

theorem repeated_residual_bound (s t d k : R) (hs : 0<s) (_hd : 0<d)
    (hk : 0<=k) (_hkd : k<=d) (h : 2*s*t=s^2+d) :
    d*(s^2*t+k*(t-2*s)) >= (d-k)*(s^2*t) := by
  have hp := repeated_critical_nonnegative s t d hs h
  have hm := OrderedRing.mul_nonneg hk hp
  grind

theorem repeated_residual_strict (s t d k : R) (hs : 0<s) (ht : 0<t)
    (hd : 0<d) (hk : 0<=k) (hkd : k<d) (h : 2*s*t=s^2+d) :
    0<s^2*t+k*(t-2*s) := by
  have hb := repeated_residual_bound s t d k hs hd hk (by grind) h
  have hs2 := OrderedRing.mul_pos hs hs
  have hst := OrderedRing.mul_pos hs2 ht
  have hdk : 0<d-k := by grind
  have hp := OrderedRing.mul_pos hdk hst
  by_cases hn : 0<s^2*t+k*(t-2*s)
  · exact hn
  · have hneg : 0<= -(s^2*t+k*(t-2*s)) := by grind
    have hm := OrderedRing.mul_nonneg (by grind : 0<=d) hneg
    grind

theorem dominance_middle_bound (x y z d : R) (hxy : x<=y) (hyz : y<=z)
    (hx : x<0) (hz : 0<z) (hd : 0<d)
    (h : x*y+x*z+y*z = -d) (hc : y*(x+z)<=0) : y^2<=d := by
  by_cases hy : 0<y
  · by_cases hsum : x+z<=0
    · have h1 := OrderedRing.mul_nonneg (a := -x-z) (b := z) (by grind) (by grind)
      have h2 := OrderedRing.mul_nonneg (a := z-y) (b := z+y) (by grind) (by grind)
      grind
    · have hh := OrderedRing.mul_pos hy (by grind : 0<x+z)
      grind
  · by_cases hneg : y<0
    · by_cases hsum : 0<=x+z
      · have h1 := OrderedRing.mul_nonneg (a := x+z) (b := -x) hsum (by grind)
        have h2 := OrderedRing.mul_nonneg (a := y-x) (b := -x-y) (by grind) (by grind)
        grind
      · have hh := OrderedRing.mul_pos (by grind : 0< -y) (by grind : 0< -(x+z))
        grind
    · have hy0 : y=0 := by grind
      grind

theorem dominance_variable_slope (x y z d k : R)
    (hxy : x<=y) (hyz : y<=z) (hx : x<0) (hz : 0<z) (hd : 0<d)
    (hk : 0<k) (hkd : k<=d) (h : x*y+x*z+y*z = -d)
    (hc : y*(x+z)<=0) (hD : x*y*z = -k*(x+y+z)) :
    x*y*z = -d*(x+y+z) := by
  have hy2 := dominance_middle_bound x y z d hxy hyz hx hz hd h hc
  have hf := middle_factor x y z d h
  have hdk : 0<=d-k := by grind
  have hdy : 0<=d-y^2 := by grind
  by_cases hy : 0<y
  · have hprod := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind : 0< -x) hy) hz
    have hsum : x+z<=0 := by
      by_cases hp : 0<x+z
      · have hh := OrderedRing.mul_pos hy hp
        grind
      · grind
    have htau : 0<x+y+z := by
      by_cases hp : 0<x+y+z
      · exact hp
      · have hneg : 0<= -(x+y+z) := by grind
        have hh := OrderedRing.mul_nonneg (by grind : 0<=k) hneg
        grind
    have ha := OrderedRing.mul_nonneg hdk (by grind : 0<=x+y+z)
    have hb := OrderedRing.mul_nonneg hdy (by grind : 0<= -(x+z))
    grind
  · by_cases hyneg : y<0
    · have hprod := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind : 0< -x) (by grind : 0< -y)) hz
      have hsum : 0<=x+z := by
        by_cases hp : x+z<0
        · have hh := OrderedRing.mul_pos (by grind : 0< -y) (by grind : 0< -(x+z))
          grind
        · grind
      have htau : x+y+z<0 := by
        by_cases hp : x+y+z<0
        · exact hp
        · have hh := OrderedRing.mul_nonneg (by grind : 0<=k) (by grind : 0<=x+y+z)
          grind
      have ha := OrderedRing.mul_nonneg hdk (by grind : 0<= -(x+y+z))
      have hb := OrderedRing.mul_nonneg hdy hsum
      grind
    · have hy0 : y=0 := by grind
      have htau : x+y+z=0 := by
        by_cases hpos : 0<x+y+z
        · have hh := OrderedRing.mul_pos hk hpos
          grind
        · by_cases hneg : x+y+z<0
          · have hh := OrderedRing.mul_pos hk (by grind : 0< -(x+y+z))
            grind
          · grind
      grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem determinant_trace_factor (x y z c d a : R)
    (h : x*y+x*z+y*z = -d) (hc : c^2=d)
    (hD : x*y*z = -d*(x+y+z)) :
    (a-x)*(a-y)*(a-z)=(a-c)*(a+c)*(a-(x+y+z)) := by grind

end SchneiderSpectralCollisions70

#print axioms SchneiderSpectralCollisions70.critical_shift
#print axioms SchneiderSpectralCollisions70.middle_factor
#print axioms SchneiderSpectralCollisions70.repeated_critical_square
#print axioms SchneiderSpectralCollisions70.repeated_critical_nonnegative
#print axioms SchneiderSpectralCollisions70.repeated_residual_bound
#print axioms SchneiderSpectralCollisions70.repeated_residual_strict
#print axioms SchneiderSpectralCollisions70.dominance_middle_bound
#print axioms SchneiderSpectralCollisions70.determinant_trace_factor

#print axioms SchneiderSpectralCollisions70.dominance_variable_slope
