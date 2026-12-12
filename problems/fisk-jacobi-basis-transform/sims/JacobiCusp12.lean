import Std
namespace JacobiCusp12

-- Exact arithmetic bounds for the first J0 zero and the local cusp constant.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

-- (q denominator)^m (m!)^2 times sum_{k=0}^m (-q)^k/(k!)^2.
def scaledJ0 (m : Nat) (num den : Int) : Int :=
  (List.range (m+1)).foldl (fun acc k =>
    acc+(-num)^k*den^(m-k)*((fact m / fact k : Nat) : Int)^2) 0

-- For r=601/250, q=r^2/4, the odd truncation is a lower bound.
theorem lower_root_sign :
    0 < scaledJ0 5 (601^2) (4*250^2) := by decide

-- For r=481/200, the even truncation is an upper bound.
theorem upper_root_sign :
    scaledJ0 6 (481^2) (4*200^2) < 0 := by decide

-- J1(r)>0 for 0<r<=481/200 from its first two alternating terms.
theorem first_two_j1_positive (r : Rat) (h0 : 0<r) (h1 : r≤481/200) :
    0 < r/2*(1-r*r/8) := by
  have hr : r*r ≤ (481/200:Rat)^2 := by
    have h := Rat.mul_nonneg (show 0≤481/200-r by grind) (show 0≤481/200+r by grind)
    grind
  have h2 : 0<1-r*r/8 := by grind
  have h3 : 0<r/2 := by grind
  exact Rat.mul_pos h3 h2

-- Positive/negative terms bounded separately on r in [601/250,481/200].
def qlo : Rat := (601/250)^2/4
def qhi : Rat := (481/200)^2/4

theorem j1_upper_rational :
    (481/200:Rat)/2*(1-qlo/2+qhi^2/12-qlo^3/144+qhi^4/2880) < 13/25 := by
  unfold qlo qhi
  grind

theorem D_upper : (481/200:Rat)^2*(13/25)^2/4 < 49/125 := by grind

-- Upper left Riemann sum (64 intervals) for J0((12/5)v)^2/(1+v).
-- Replace J0 by its even fourth partial sum at each left endpoint.
def uNumerator (i : Nat) : Int := scaledJ0 4 (36*(i : Int)^2) (25*64^2)
def uDenominator : Int := (25*64^2)^4*(24)^2

def common : Nat := fact 127 / fact 63

def riemannNumerator : Int :=
  (List.range 64).foldl (fun acc i =>
    acc+uNumerator i^2*((common/(64+i) : Nat) : Int)) 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem riemann_upper :
    100*riemannNumerator < 39*uDenominator^2*(common : Int) := by decide

theorem cusp_product_bound :
    (16:Rat)*(49/125)*(39/100) < 5/2 := by grind

-- The quadratic in epsilon is maximized at epsilon=-d/(4D);
-- cross-multiplied square identity avoids any division by an unknown.
theorem optimum_identity (D d e : Rat) :
    16*D*(-d*e/2-D*e*e) = d*d-(4*D*e+d)^2 := by grind

#print axioms lower_root_sign
#print axioms upper_root_sign
#print axioms first_two_j1_positive
#print axioms j1_upper_rational
#print axioms D_upper
#print axioms riemann_upper
#print axioms cusp_product_bound
#print axioms optimum_identity
end JacobiCusp12
