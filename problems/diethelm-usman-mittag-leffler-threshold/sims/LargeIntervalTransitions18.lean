import Std

namespace LargeIntervalTransitions18

/-- Raw gamma moments with inverse shape variable x=1/N. -/
def r1 (x : Int) := 1+x
def r2 (x : Int) := (1+x)*(1+2*x)
def r3 (x : Int) := (1+x)*(1+2*x)*(1+3*x)
def r4 (x : Int) := (1+x)*(1+2*x)*(1+3*x)*(1+4*x)

theorem central1 (x : Int) : r1 x - 1 = x := by
  unfold r1
  omega
theorem central2 (x : Int) : r2 x - 2*r1 x + 1 = x+2*x^2 := by
  unfold r1 r2
  grind
theorem central3 (x : Int) : r3 x - 3*r2 x + 3*r1 x - 1 = 5*x^2+6*x^3 := by
  unfold r1 r2 r3
  grind
theorem central4 (x : Int) : r4 x - 4*r3 x + 6*r2 x - 4*r1 x + 1 = 3*x^2+26*x^3+24*x^4 := by
  unfold r1 r2 r3 r4
  grind

/-- Algebraic stationary-point relation after clearing denominators.
    b, g1, g2 are the first saddle correction and the first two derivatives.
    C is the first nonzero expectation coefficient of the signed density. -/
theorem stationary_coefficient (u b g1 g2 c : Int)
    (hb : 2*(1+u)*(b+u)*g1+2*u^2*g1+(1+u)*u^2*g2=0)
    (hc : 2*c=2*(b+u)*g1+u^2*g2) :
    2*(1+u)*c = -2*u^2*g1 := by
  grind

/-- The extra constant in log K compared with log C is exactly canceled
    by the stationary displacement in the time expansion. -/
theorem constant_cancellation (u v b logK logC : Int)
    (_hv : v = 1+u)
    (h : u^2*(logK-logC)=v*b) :
    u^2*logK-v*b=u^2*logC := by
  grind

/-- The linear prefactor in the crossover comes from the same signed saddle
    coefficient, not from a Gaussian value at a nonzero amplitude. -/
theorem local_profile (u y g c : Int)
    (h : (1+u)*c = -u^2*g) :
    (1+u)*(c-u^2*g*y) = (1+u)*c*(1+(1+u)*y) := by
  grind

end LargeIntervalTransitions18
