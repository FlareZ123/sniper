import Std
set_option maxHeartbeats 1000000

-- Polar gradient estimate: squared inverse-cosine loss.
theorem slope_numerator (eps : Rat) :
    (1+eps)*(1+eps)-(1-eps)*(1-eps)=4*eps := by grind

-- Radius of inner-ball section, before taking its square root.
theorem inner_section (R H t : Rat) :
    R*R-(H-t)*(H-t)=(R-H+t)*(R+H-t) := by grind

theorem cap_depth (eps t H R : Rat)
    (ht : 4*eps<=t) (hHR : H-R<=2*eps) :
    t/2<=R-H+t := by grind

-- Exponents in the mixed cap penalty and gradient interpolation.
theorem interpolation_floor (n : Rat) :
    4+(n+3)*(n-1)=(n+1)*(n+1) := by grind

theorem rough_gain_exponent (n : Rat) :
    (n+1)*(n-1)+4*n-(n+3)*(n-1)=2*(n+1) := by grind

theorem spherical_gain_exponent (n : Rat) :
    (n-1)*(n+1)=n*n-1 := by grind

theorem truncation_normalization_gap (n : Rat) (hn : 1<n) :
    (n+3)/2 < n+1 := by grind

-- Strict smooth-versus-rough threshold in every dimension.
theorem small_smooth_gap (n : Rat) (hn : 2<=n) :
    1<1+(n-1)*(n-1)/8 := by
  have h : 0< (n-1)*(n-1) := Rat.mul_pos (by grind) (by grind)
  grind

theorem large_smooth_gap (n : Rat) (hn : 6<=n) :
    1<n-2 := by grind

#print axioms slope_numerator
#print axioms inner_section
#print axioms cap_depth
#print axioms interpolation_floor
#print axioms rough_gain_exponent
#print axioms spherical_gain_exponent
#print axioms truncation_normalization_gap
#print axioms small_smooth_gap
#print axioms large_smooth_gap
