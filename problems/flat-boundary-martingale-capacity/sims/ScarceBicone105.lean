import Std
namespace ScarceBicone105

-- D=3, m=2, n=1, t=1/2.
def M (i : Nat) : Rat := (1-(1/2 : Rat)^(i+2))/(i+2)
def alpha : Rat := 811/1040
def gamma : Rat := 19/1040
def cap : Rat := 283/260
def p : Rat := 38/849
def q1 : Rat := 19/1698
def q2 : Rat := 19/566
def Q : Rat := 811/849

theorem tailMass : (2*alpha-1)*M 0 + 2*(gamma-alpha)*M 1 + M 2 = 0 := by decide +kernel
theorem tailMoment : (2*alpha-1)*M 1 + 2*(gamma-alpha)*M 2 + M 3 = 0 := by decide +kernel
theorem normalization : alpha = cap*3*(1-p)/4 ∧ gamma = cap*3*p/8 := by decide +kernel
theorem weights : 0 < q1 ∧ q1 < q2 ∧ q1+q2=p ∧ p+Q=1 ∧ p < 2/15 := by decide +kernel

-- Exact integral polynomials for 0 <= a <= b <= 1.
-- Conditional expectation for r > b:
-- 2r/3 -(a+b)/2 +(a-b)^2/(2r) + (3a*b^2-b^3)/(6r^2).
-- These antiderivative evaluations use powers r^3 and r^2.
def vol (a b : Rat) : Rat :=
  -(2*a^5-20*a^2+5*a*b^4-30*a*b^2+40*a*b+15*a-b^5+10*b^3-20*b^2+15*b-16)/30

def surf (a b : Rat) : Rat :=
  -(1641*a^4-10074*a^2+6260*a*b^3-19464*a*b^2+20148*a*b+6640*a-1565*b^4+6488*b^3-10074*b^2+6944*b-6944)/13584

theorem equalCut : vol (1/2) (1/2) = 53/480 ∧ surf (1/2) (1/2) = 689/6792 ∧ vol (1/2) (1/2) = cap*surf (1/2) (1/2) := by decide +kernel
theorem shiftedCut : vol (9/20) (11/20) = 914009/8000000 ∧ surf (9/20) (11/20) = 9432491/90560000 := by decide +kernel
theorem strictGain : vol (9/20) (11/20) - cap*surf (9/20) (11/20) = 366013/416000000 ∧ 0 < vol (9/20) (11/20) - cap*surf (9/20) (11/20) := by decide +kernel
theorem ratioGain : vol (9/20) (11/20) / surf (9/20) (11/20) - cap = 103581679/12262238300 := by decide +kernel

-- A generic algebraic identity underlying the choice of perturbation size.
theorem quadraticIdentity (c h e k : Rat) (hk : k ≠ 0) :
    c*(h*e)*((h*e)/(2*k)) - c*k*((h*e)/(2*k))^2
      = c*(h*e)^2/(4*k) := by
  grind

theorem quadraticPositive (c h e k : Rat)
    (hc : 0 < c) (hh : 0 < h) (he : 0 < e) (hk : 0 < k) :
    0 < c*(h*e)*((h*e)/(2*k)) - c*k*((h*e)/(2*k))^2 := by
  rw [quadraticIdentity c h e k (by grind), Rat.div_def]
  exact Rat.mul_pos (Rat.mul_pos hc (Rat.pow_pos (Rat.mul_pos hh he))) (Rat.inv_pos.mpr (Rat.mul_pos (by decide) hk))

#print axioms quadraticPositive
#print axioms tailMass
#print axioms tailMoment
#print axioms normalization
#print axioms weights
#print axioms equalCut
#print axioms shiftedCut
#print axioms strictGain
#print axioms ratioGain
#print axioms quadraticIdentity
end ScarceBicone105
