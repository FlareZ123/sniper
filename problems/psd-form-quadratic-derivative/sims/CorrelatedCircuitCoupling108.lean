import Std

namespace CorrelatedCircuitCoupling108

-- All certificates use rational arithmetic; real PSD/minimax/Brouwer
-- arguments and the projection construction are in the written proof.

theorem halfChord (x : Rat) (h0 : 0 <= x) (h1 : x <= 1) :
    (1 + x) * (1 - x / 2) - 1 = x * (1 - x) / 2 := by grind

theorem generalChord (b x : Rat) :
    (1 + b - b*x) * (1 + b*x) - (1+b) = b*b*x*(1-x) := by grind

theorem thetaChord (t x : Rat) :
    ((1-t)+t*x)*(1-t*x)-(1-t) = t*t*x*(1-x) := by grind

theorem rowNormalization (n c theta t : Rat) (ht : t != 0)
    (h : c = n - theta/t) : c*t = n*t-theta := by
  subst c
  have hz : theta/t*t = theta := by grind
  grind

theorem diagonalRewrite (s b d k tau : Rat) (hs : s = b-k*tau) :
    s + (1-d)*k*tau = b-d*k*tau := by grind

theorem marginalDamping (x e : Rat) :
    (x*x+e)*(x*x+e)-4*e*x*x = (x*x-e)*(x*x-e) := by grind

theorem threeTwoBetaBound : (16 : Rat)*(1+2/3)/(5*(4+2/3))-1-(2/5)*(7/25) = 27/875 := by grind

theorem fourOneBetaBound : (16 : Rat)*(1+19/20)/(5*(4+19/20))-1-(2/5)*(61/100) = 137/8250 := by grind

theorem alignedThreeTwo : (16 : Rat)*(1+1)/(5*(4+1))-1-(2/5)*(1/5) = 1/5 := by grind

theorem alignedFourOne : (16 : Rat)*(1+1)/(5*(4+1))-1-(2/5)*(3/5) = 1/25 := by grind

theorem twoNullAligned : (6 : Rat)*(5-1/(2*(1/5))) = 15 := by grind

theorem twoNullNearUniform : (6 : Rat)*(5-1/(2*(3/14))) = 16 := by grind

theorem oneExceptionalRow : (10 : Rat)+2*(5-1/(2*(1/4))) = 16 := by grind

theorem ratioToFraction : (12/11 : Rat)/(12/11+4) = 3/14 := by grind

theorem balancedFourColumnBeta : (16 : Rat)*(1+3/4)/(4*(4+3/4))-1-(7/10)*(1/10) = 767/1900 := by grind

theorem balancedFourColumnExtra : (16 : Rat)*(1+4/5)/(4*(4+4/5))-1-(7/10)*(1/18) = 83/180 := by grind

theorem sqrtBound1 : (4/5 : Rat)^2 <= 2/3 := by grind

theorem sqrtBound2 : (19/20 : Rat)^2 <= 19/20 := by grind

theorem sqrtBound3 : (4/5 : Rat)^2 <= 3/4 := by grind

theorem sqrtBound4 : (8/9 : Rat)^2 <= 4/5 := by grind

theorem costExtra1 : (16 : Rat)/(1+83/180)+4+1 <= 16 := by grind

theorem costExtra2 : (16 : Rat)/(1+767/1900)+4 <= 16 := by grind

theorem alignedSpare : (16 : Rat)/(1+1/5)+2 <= 16 := by grind

theorem balancedAlignedSpare : (16 : Rat)*(4+1)/(4*8) = 5/2 := by grind

theorem balancedAlignedActualCost : (4 : Rat)*(4+1)/2+4+2 = 16 := by grind

theorem threeSixBalanced : (6 : Rat)*(3+1)/2+4 = 16 := by grind

theorem massProjection (b c x y : Rat) :
    (b*x)*(c*y) = b*c*x*y := by grind

theorem ratioPure (u ni n np : Rat) :
    u*(16*u*ni-np)-(16*ni-n)=16*(u*u-1)*ni-(u*np-n) := by grind

#print axioms halfChord
#print axioms generalChord
#print axioms thetaChord
#print axioms rowNormalization
#print axioms diagonalRewrite
#print axioms marginalDamping
#print axioms threeTwoBetaBound
#print axioms fourOneBetaBound
#print axioms alignedThreeTwo
#print axioms alignedFourOne
#print axioms twoNullAligned
#print axioms twoNullNearUniform
#print axioms oneExceptionalRow
#print axioms ratioToFraction
#print axioms balancedFourColumnBeta
#print axioms balancedFourColumnExtra
#print axioms sqrtBound1
#print axioms sqrtBound2
#print axioms sqrtBound3
#print axioms sqrtBound4
#print axioms costExtra1
#print axioms costExtra2
#print axioms alignedSpare
#print axioms balancedAlignedSpare
#print axioms balancedAlignedActualCost
#print axioms threeSixBalanced
#print axioms massProjection
#print axioms ratioPure

end CorrelatedCircuitCoupling108
