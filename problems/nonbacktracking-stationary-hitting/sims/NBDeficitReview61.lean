import Lean

/- Independent scalar identities for the Critic square-root-deficit review.
   Graph incidence, spanning trees and Markov-chain reductions are analytic. -/
namespace NBDeficitReview61

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hh := Rat.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -x by grind)
    grind

-- Midpoint identity without division by the degree.
theorem midpoint (d a b B g : Rat)
    (h : (d-1)*a+b=(d-1)*g+d*B) :
    d*(a+b)=2*d*B+2*(d-1)*g+(d-2)*(b-a) := by grind

-- After multiplying the normalized gap by N^2/d.
theorem gap_normalization (d N n E Ep : Rat)
    (hd : d ≠ 0) (hN : N ≠ 0) :
    d/N * ((Ep+n-1)/N) - (d/N*E/N+n*d/N/N+1/d-2/N) =
      d/N^2*(Ep-E-(N/d-1)^2) := by grind

-- The elementary resistance trial bound is exact when currents cannot change.
theorem bridge_two_port (A B : Rat) :
    A^2+B^2-(A+B)^2/2=(A-B)^2/2 := by grind

theorem triangle_attachment (q : Rat) :
    (1-7*q)^2+2*(2*q)^2-(1-3*q)^2/3=2/3*(1-9*q)^2 := by grind

def base (A x : Rat) : Rat := (x^2+(A-x)^2)/6

def augmented (A B x : Rat) : Rat := 2/3*x^2+(A-x)^2/6+(A-x+B)^2/2

theorem base_min (A x : Rat) : base A (A/2) ≤ base A x := by
  have h := sq_nonneg (x-A/2)
  unfold base
  grind

theorem augmented_min (A B x : Rat) :
    augmented A B (A/2+3*B/8) ≤ augmented A B x := by
  have h := sq_nonneg (x-A/2-3*B/8)
  unfold augmented
  grind

theorem triangle_other (A B : Rat) :
    2*(augmented A B (A/2+3*B/8)-base A (A/2))-(A+B)^2/2=B^2/8 := by
  unfold base augmented
  grind

theorem variance_split (q a b : Rat) (h : a+b=q) :
    a*(1-a)+b*(1-b)=q-a*a-b*b := by grind

theorem charge_identity (k s w rho : Rat) (h : w*(k-1)=rho+1/6) :
    w*(k-s)-rho+(w-1/6)*(s-1)=(2-s)/6 := by grind

theorem branch_bound (H L y Qs Ql : Rat)
    (hH : H ≤ 6*y+Qs/2+(H+y+Ql)/4)
    (hL : Ql=L-H+2+y) (hy : 0 ≤ y) :
    3*(H+L) ≤ 50*y+4*Qs+5*Ql := by grind

theorem chain_translate (r z a : Rat) (hr : 0 ≤ r) (hz : 0 ≤ z)
    (h : z+a ≤ 1) : 0 ≤ r*z*(1-z-a) := by
  exact Rat.mul_nonneg (Rat.mul_nonneg hr hz) (by grind)

theorem chain_bound (r m : Rat) (hr : 1 ≤ r) (hm : r ≤ m) :
    3*r*(r-1)*m-r*(r-1)*(2*r-1) ≥ r*(r-1)*m := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ r by grind) (show 0 ≤ r-1 by grind)) (show 0 ≤ 2*m-2*r+1 by grind)
  grind

theorem binary_optimum (k x : Rat) :
    2*k*k/3+2*x*x/3-4*k*x/3=2*(k-x)^2/3 := by grind

#print axioms midpoint
#print axioms gap_normalization
#print axioms bridge_two_port
#print axioms triangle_attachment
#print axioms base_min
#print axioms augmented_min
#print axioms triangle_other
#print axioms variance_split
#print axioms charge_identity
#print axioms branch_bound
#print axioms chain_translate
#print axioms chain_bound
#print axioms binary_optimum
end NBDeficitReview61
