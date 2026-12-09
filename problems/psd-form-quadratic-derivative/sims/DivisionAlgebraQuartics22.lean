import Std

/-! Rational coefficient checks for the division-algebra quartic derivative paper.
The measure, tensor, spectral and positivity arguments are proved in prose. -/

theorem covariance_radial_coefficient (d n k : Rat) :
    (d+n+k-1)*(d+n+k-2) - (d-1+2*k)*(d+n+k-2) =
      (n-k)*(d+n+k-2) := by grind

-- A+2-(n-1)/B, after multiplication by b+2, is the threshold factor.
theorem threshold_polynomial (b n : Rat) :
    (b+8)+2*(b+2)-(n-1)*b = 4*b+12-b*n := by grind

-- Weighted square completion for an individual component: all divisions
-- are represented by their reciprocal identities.
theorem fusion_square (M u c h inv : Rat)
    (hi : M*inv=1) :
    M*(u+inv*(c-h))^2 = M*u*u+2*u*c-2*u*h+inv*(c-h)^2 := by grind

theorem endpoint_trace_coefficients (b A B s r : Rat)
    (ha : (b+2)*A=b+8) (hb : b*B=b+2)
    (hs : (A+1)*s= -1) (hr : B*(A+1)*r=1) :
    2*(b+5)*s= -(b+2) ∧ 2*(b+5)*r=b := by grind

theorem trace_endpoint (b n : Rat) (h : b*n=4*b+12) :
    b*n-2*b-2=2*(b+5) := by grind

theorem coefficient_system (a b c delta d : Rat)
    (h1 : a+b*delta=1) (h2 : b*d+c= -2) (h3 : 2*b*delta+c=0) :
    2*a+2*b*d+c= -2 := by grind

theorem row_coefficients (n a b c delta d : Rat)
    (ha : (n-2)*(n+1)*(a-1)=2)
    (hb : (n-2)*b= -2*n)
    (hc : (n-2)*(n+1)*c=4)
    (hd : (n+1)*d=n-1)
    (he : n*(n+1)*delta=1)
    (hn : n*(n-2)*(n+1) ≠ 0) :
    a+b*delta=1 ∧ b*d+c= -2 ∧ 2*b*delta+c=0 := by
  constructor
  · have hh : n*(n-2)*(n+1)*(a+b*delta-1)=0 := by grind
    exact (by have := (Rat.mul_eq_zero.mp hh); grind)
  · constructor
    · have hh : n*(n-2)*(n+1)*(b*d+c+2)=0 := by grind
      exact (by have := (Rat.mul_eq_zero.mp hh); grind)
    · have hh : n*(n-2)*(n+1)*(2*b*delta+c)=0 := by grind
      exact (by have := (Rat.mul_eq_zero.mp hh); grind)

theorem rank_two_equal (A B c : Rat) (h : A-B=c*(A-B)) (hc : c ≠ 1) : A=B := by
  have hz : (1-c)*(A-B)=0 := by grind
  have hh := Rat.mul_eq_zero.mp hz
  grind

theorem rank_two_contradiction (n l : Rat)
    (h : n*(n+1)-2*n*l=n*(n-1)+4*(1-l)) (hn : n ≠ 2) : l=1 := by
  have hz : (n-2)*(1-l)=0 := by grind
  have hh := Rat.mul_eq_zero.mp hz
  grind

theorem two_value_one (n R : Rat)
    (hR : 2*n*(n+1)*R=n*n-n+4)
    (h : n*(n+1)*R=(n+1)^2-3*n) : n=2 ∨ n= -1 := by
  have hz : (n-2)*(n+1)=0 := by grind
  have hh := Rat.mul_eq_zero.mp hz
  grind

theorem two_value_two (n R : Rat)
    (hR : 2*n*(n+1)*R=n*n-n+4)
    (h : 2*(n-1)*(n+1)*R=(n+1)^2-6*(n-1)) : n=2 ∨ n= -1 := by
  have hz : (n-2)*(n+1)=0 := by grind
  have hh := Rat.mul_eq_zero.mp hz
  grind

theorem three_value (n R : Rat)
    (hR : 2*n*(n+1)*R=n*n-n+4) (h : R=1/2) : n=2 := by grind

theorem axis_coefficient (b n e : Rat) :
    6*(b+4)*(1+e)-2*b*(n-1)=2*(4*b+12-b*n)+6*(b+4)*e := by grind

#print axioms covariance_radial_coefficient
#print axioms threshold_polynomial
#print axioms fusion_square
#print axioms endpoint_trace_coefficients
#print axioms trace_endpoint
#print axioms coefficient_system
#print axioms row_coefficients
#print axioms rank_two_equal
#print axioms rank_two_contradiction
#print axioms two_value_one
#print axioms two_value_two
#print axioms three_value
#print axioms axis_coefficient
