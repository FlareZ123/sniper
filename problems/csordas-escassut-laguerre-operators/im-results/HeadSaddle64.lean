import Std
namespace HeadSaddle64

-- Unit-circle Gaussian contribution.
theorem gaussian_circle (x y : Rat) (h : x*x+y*y=1) :
    x*x-y*y+1=2*x*x := by grind

-- Squared-distance quotient of a real root on the unit circle.
theorem root_distance (a x y : Rat) (h : x*x+y*y=1) :
    (x-a)*(x-a)+y*y=(1+a*a)-2*a*x := by grind

-- Cancellation of the anchored real exponential in the combined contour.
theorem real_tilt_cancel (m l x y : Rat) :
    l*x + (m*y-l*x) - m = -m*(1-y) := by grind

-- e^(i theta)=x+i y: 1-e^(2i theta)=-2i e^(i theta)sin(theta).
theorem vanishing_amplitude (x y : Rat) (h : x*x+y*y=1) :
    1-(x*x-y*y)=2*y*y ∧ -(2*x*y)= -2*x*y := by grind

-- Real part of 2 i L (1-i epsilon)^2 at L>=0.
theorem steep_positive (l e : Rat) :
    -(2*l)*(-2*e)=4*l*e := by grind

-- Real part of 2 i L (1+i epsilon)^2 at L<=0.
theorem steep_negative (l e : Rat) :
    -(2*l)*(2*e)=4*(-l)*e := by grind

-- Completion of the square in the secondary-saddle estimate.
theorem secondary_square (m l c x : Rat) :
    -2*m + c*m*x-l*x*x = -2*m+(c*m/2)*(c*m/2)/l-l*(x-c*m/(2*l))*(x-c*m/(2*l)) ∨ l=0 := by
  by_cases h : l=0
  · exact Or.inr h
  · left
    grind

-- The nonreal endpoint remains strictly above the real axis.
theorem upper_endpoint (y m d r : Rat) (hy : 0<y) (hm : r<m) (hd : -r<=d) :
    0 < y*(m+d) := by
  exact Rat.mul_pos hy (by grind)

#print axioms gaussian_circle
#print axioms root_distance
#print axioms real_tilt_cancel
#print axioms vanishing_amplitude
#print axioms steep_positive
#print axioms steep_negative
#print axioms secondary_square
#print axioms upper_endpoint
end HeadSaddle64
