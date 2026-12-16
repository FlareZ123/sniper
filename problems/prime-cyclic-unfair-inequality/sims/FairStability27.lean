import Std

/-! Scalar algebra for the partial-permutation quantitative separator.
The finite-set completion and summation arguments are in the analytic proof. -/
namespace FairStability27

theorem covariance_identity (c x y beta : Rat) :
    (c+x-y)*(y-beta) + (x-y)*(x-y)/2 =
      c*(y-beta)-beta*(x-y)+(x*x-y*y)/2 := by grind

theorem missing_penalty (n a b : Rat) (hn : 0 ≤ n)
    (ha0 : -2*n ≤ a) (ha1 : a ≤ 2*n)
    (hb0 : -n ≤ b) (hb1 : b ≤ n) :
    -(2*n*n+1) ≤ a*b-1 := by
  by_cases h : 0 ≤ a
  · have hb : 0 ≤ b+n := by grind
    have ha : 0 ≤ 2*n-a := by grind
    have h1 := Rat.mul_nonneg h hb
    have h2 := Rat.mul_nonneg hn ha
    grind
  · have ha : 0 ≤ -a := by grind
    have hb : 0 ≤ n-b := by grind
    have hc : 0 ≤ a+2*n := by grind
    have h1 := Rat.mul_nonneg ha hb
    have h2 := Rat.mul_nonneg hn hc
    grind

theorem normalized_margin (inside missing count sqsum : Rat)
    (hm : 0 ≤ missing) (hc : count = inside+missing)
    (hs : inside ≤ sqsum) :
    -sqsum/2-missing ≤ -count/2 := by grind

theorem local_inverse (rho k e : Rat) (hk : 0 < k)
    (hr : 0 ≤ rho) (hsmall : rho ≤ 2*k)
    (he : rho*k-rho*rho/4 ≤ e) : rho*k/2 ≤ e := by
  have h1 : 0 ≤ rho*(2*k-rho) := Rat.mul_nonneg hr (by grind)
  grind

#print axioms covariance_identity
#print axioms missing_penalty
#print axioms normalized_margin
#print axioms local_inverse
end FairStability27
