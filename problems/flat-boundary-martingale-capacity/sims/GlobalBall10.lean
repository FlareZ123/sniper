import Std
set_option maxHeartbeats 1000000

theorem width_lower (n w lam : Rat)
    (hn : 0<n) (hw : 2*lam<=w) (hl : 1<=2*n*lam) :
    1<=n*w := by
  have h : 0 <= n*(w-2*lam) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem john_axis_lower (n w a : Rat)
    (hn : 0<n) (hw : 1<=n*w) (ha : w<=2*n*a) :
    1<=2*n*n*a := by
  have h : 0<=n*(2*n*a-w) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem centroid_radial_norm (m s : Rat) (hm : 0<=m) (hs : s<=1) :
    s-2*m+1<=2 := by grind

theorem overshoot_exponent (n : Rat) :
    (n-1)+(n+3)=2*(n+1) := by grind

theorem overshoot_dominance (n : Rat) (hn : 1<n) :
    (n+1)*(n+1)<n*(n+3) := by grind

theorem spike_penalty (n : Rat) :
    (n+1)-(n-1)/2=(n+3)/2 := by grind

theorem tilt_smaller (n t : Rat) (hn : 0<n) (ht : n*t=n+1) :
    1<t := by
  by_cases h : 1<t
  · exact h
  · have h' : 0<=n*(1-t) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem shape_volume_power (n : Rat) (hn : 1<n) :
    1<(n+1)/2 := by grind

theorem cone_contact_gap (h : Rat) :
    (1+h)*(1+h)-1=2*h+h*h := by grind

#print axioms width_lower
#print axioms john_axis_lower
#print axioms centroid_radial_norm
#print axioms overshoot_exponent
#print axioms overshoot_dominance
#print axioms spike_penalty
#print axioms tilt_smaller
#print axioms shape_volume_power
#print axioms cone_contact_gap
