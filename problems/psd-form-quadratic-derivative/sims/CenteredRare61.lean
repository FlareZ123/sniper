import Std
namespace CenteredRare61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Centered two-point distribution, with unscaled mean h.
theorem centered_first (h : Rat) :
    (1+h)*(1-h)+(1-h)*(-1-h)=0 := by grind
theorem centered_second (h : Rat) :
    (1+h)*(1-h)^2+(1-h)*(-1-h)^2=2*(1-h*h) := by grind
theorem centered_third (h : Rat) :
    (1+h)*(1-h)^3+(1-h)*(-1-h)^3= -4*h*(1-h*h) := by grind
theorem centered_fourth (h : Rat) :
    (1+h)*(1-h)^4+(1-h)*(-1-h)^4=2*(1-h*h)*(1+3*h*h) := by grind

theorem fourth_variance_skew (d h : Rat) :
    d^2*(1-h*h)*(1+3*h*h) = (d*(1-h*h))^2+4*h*h*d*(d*(1-h*h)) := by grind

theorem residual (w p2 a t gamma2 e : Rat) :
    w+p2*p2+p2*gamma2+6*p2*a+p2*e-2*(w+p2*t)+w =
      p2*(6*a-2*t+p2+gamma2+e) := by grind

theorem initial_bound (x p m : Rat) (hx : 0 <= x) (hp : 0 <= p) (hm : 0 <= m) :
    90*x*x*p*p+15*p^4+15*m*m+120*x*p*m <= (10*x*p+6*m+4*p*p)^2 := by
  have hxp := Rat.mul_nonneg hx hp
  have hm2 := Rat.mul_nonneg hm hm
  have hp2 := Rat.mul_nonneg hp hp
  have hp4 := Rat.mul_nonneg hp2 hp2
  have hxp2 := Rat.mul_nonneg hxp hxp
  have hp3x := Rat.mul_nonneg hxp hp2
  have hmp2 := Rat.mul_nonneg hm hp2
  grind

theorem refined_bound (p m : Rat) (hp : 0 <= p) (hm : 0 <= m) :
    750*p*p+15*m*m+420*p*m <= (28*p+8*m)^2 := by
  have hp2 := Rat.mul_nonneg hp hp
  have hm2 := Rat.mul_nonneg hm hm
  have hpm := Rat.mul_nonneg hp hm
  grind

theorem constants :
    ((13/14 : Rat)*12 > 111/10+1/441) /\
    ((5/6 : Rat)+1/441<21/25) /\
    ((48 : Rat)+2*(21/25)+1/1764<50) /\
    ((17/720 : Rat)^2>1/1800) /\
    ((28 : Rat)*(17/720)+8/1800=599/900) /\
    ((599/900 : Rat)<2/3) /\
    ((28 : Rat)/50+8/2500=352/625) := by decide +kernel

def prodBound (eta H L : Rat) : Rat :=
    (8*L+(128/3)*eta+4*H*(111/5+L))*(111/10+L)
theorem full_rare_A : prodBound (1/100) (1/200) (352/625) < 64 := by decide +kernel
theorem full_rare_B : prodBound 0 (1/100) (352/625) < 64 := by decide +kernel
theorem arbitrary_heavy : prodBound (1/10) (1/100) (1/20) < 64 := by decide +kernel
theorem equal_main : prodBound 0 0 (2/3) < 64 := by decide +kernel
#print axioms centered_first
#print axioms centered_second
#print axioms centered_third
#print axioms centered_fourth
#print axioms fourth_variance_skew
#print axioms residual
#print axioms initial_bound
#print axioms refined_bound
#print axioms constants
#print axioms full_rare_A
#print axioms full_rare_B
#print axioms arbitrary_heavy
#print axioms equal_main
end CenteredRare61
