import Std
namespace NonhorizontalEven104

theorem nonhorizontal_expansion (n rho alpha beta : Rat) :
    (n-1)*(1-alpha)+(n-3+rho)*(1-beta)+(4-rho)*(alpha-beta) =
    2*n-4+rho-(n-5+rho)*alpha-(n+1)*beta := by grind

theorem nonhorizontal_decay (n rho alpha delta beta : Rat)
    (hn : 6 ≤ n) (hr : 0 ≤ rho) (_hd : 0 ≤ delta)
    (ha : delta ≤ alpha) (hb : 0 ≤ beta) :
    2*n-4+rho-(n-5+rho)*alpha-(n+1)*beta ≤
    2*n-4+rho-(n-5+rho)*delta := by
  have h1 := Rat.mul_nonneg (show 0 ≤ n-5+rho by grind) (show 0 ≤ alpha-delta by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ n+1 by grind) hb
  grind

theorem lowV_single_decay (n rho alpha delta beta : Rat)
    (hn : 6 ≤ n) (hr : 0 ≤ rho) (_hd : 0 ≤ delta)
    (ha : delta ≤ alpha) (hb : 0 ≤ beta) :
    (n-1)*(1-alpha)+(n-3+rho)*(1-beta)+(alpha-beta)+(2-rho)*alpha ≤
    2*n-4+rho-(n-5+rho)*delta := by
  have h1 := Rat.mul_nonneg (show 0 ≤ n-4+rho by grind) (show 0 ≤ alpha-delta by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ n-2+rho by grind) hb
  grind

theorem lowV_multiple_decay (n rho alpha delta beta : Rat)
    (hn : 6 ≤ n) (hr : 0 ≤ rho) (_hd : 0 ≤ delta)
    (ha : delta ≤ alpha) (hb : 0 ≤ beta) :
    (n-1)*(1-alpha)+(n-3+rho)*(1-beta)+3*(alpha-beta)+(1-rho)*alpha ≤
    2*n-4+rho-(n-5+rho)*delta := by
  have h1 := Rat.mul_nonneg (show 0 ≤ n-5+rho by grind) (show 0 ≤ alpha-delta by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ n+rho by grind) hb
  grind

theorem strict_gain (n rho delta : Rat) (hd : 0 < delta) (hr : rho < 1) :
    (n-7+2*rho)*delta < (n-5+rho)*delta := by
  have h := Rat.mul_pos (show 0 < 2-rho by grind) hd
  grind

theorem positive_saving (n rho delta : Rat) (hn : 6 ≤ n) (hr : 0 < rho) (hd : 0 < delta) :
    0 < (n-5+rho)*delta := by
  exact Rat.mul_pos (by grind) hd

theorem top_scale (n rho B delta : Rat) (h : 2*B*delta ≤ rho) :
    2*n-4+B*delta ≤ 2*n-4+rho-rho/2 := by grind

theorem high_rank_gap (n r : Rat) (hn : 6 ≤ n) (hr : 3 ≤ r) :
    r*(n-1)-(r-1)*(2*n-4) ≤ 5-n := by
  have h1 := Rat.mul_nonneg (show 0 ≤ r-3 by grind) (show 0 ≤ n-3 by grind)
  grind

theorem reanchor_eval (a b c d x y u v : Int) (h : a*d-b*c=1) :
    (x*d-y*c)*(a*u+b*v)+(a*y-b*x)*(c*u+d*v)=x*u+y*v := by
  grind

theorem sextic_pair_identity (u v : Int) :
    (u^3-1344*u-10240)+(v^3-1344*v-10240)+20480 =
    (u+v)*(u^2-u*v+v^2-1344) := by grind

#print axioms nonhorizontal_expansion
#print axioms nonhorizontal_decay
#print axioms lowV_single_decay
#print axioms lowV_multiple_decay
#print axioms strict_gain
#print axioms positive_saving
#print axioms top_scale
#print axioms high_rank_gap
#print axioms reanchor_eval
#print axioms sextic_pair_identity
end NonhorizontalEven104
