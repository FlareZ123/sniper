import Std
namespace RankTwoRationalSlope5

def D0 (c h e : Int) := 2*e*(c-h)-c*h

def G0 (c h e s : Int) :=
  -10*h^2+24*h*e+32*c*h+32*e^2-8*c*e-11*c^2+s*(32*c*e+16*c^2)

def G (c h e m s : Int) :=
  2*m^2*D0 c h e*(8*h-6*e-11*c)
  +3*(c-h)*(m^2*(c^2-4*e^2-4*e*c)-(D0 c h e)^2)
  +2*m^3*G0 c h e s+4*m^4*(10*h+8*e-6*c)

def Q (h e m : Int) :=
  6*e^2*h+16*e^2*m-16*e*h^2+12*e*h*m-10*h^3-5*h^2*m

def f (r z : Int) := (3+8*r)*z+3*r-4

def q (r z : Int) := (6+16*r)*z^2+(-16+12*r)*z-10-5*r

theorem gamma_mod_c (c h e m s : Int) (hm : m^2=h*(2*c-h)) :
  G c h e m s+4*h^2*Q h e m =
  2*c*(3*c^3*h-6*c^2*e^2-50*c^2*e*h-32*c^2*h^2+32*c^2*h*m*s-22*c^2*h*m
      -18*c*e^2*h+180*c*e*h^2+64*c*e*h*m*s-16*c*e*h*m+104*c*h^3
      -16*c*h^2*m*s+75*c*h^2*m+36*e^2*h^2+64*e^2*h*m-140*e*h^3
      -32*e*h^2*m*s+56*e*h^2*m-84*h^4-52*h^3*m) := by
  simp only [G,G0,D0,Q]
  grind

theorem linear_quadratic_resultant (r z : Int) :
  (3+8*r)*q r z-f r z*(2*(3+8*r)*z-2*(3*r-4)-16+12*r) =
    -58*(r^2+1)-47*r-4 := by
  simp only [f,q]
  grind

theorem residual_norm (r : Int) :
  (47*r+4)*(4-47*r) = 2225-2209*(r^2+1) := by grind

theorem rational_cancellation_mod_c (c h m e s U : Int)
  (ha : c*U*G c h e m s = 4*m^3*(3*c^2-10*c*h+5*h^2)*((1-2*s)*(h+m)+2*c*s)) :
  c ∣ 20*m^3*h^2*(1-2*s)*(h+m) := by
  refine ⟨U*G c h e m s -4*m^3*(3*c-10*h)*((1-2*s)*(h+m)+2*c*s)-40*m^3*h^2*s, ?_⟩
  grind

#print axioms gamma_mod_c
#print axioms linear_quadratic_resultant
#print axioms residual_norm
#print axioms rational_cancellation_mod_c
end RankTwoRationalSlope5
