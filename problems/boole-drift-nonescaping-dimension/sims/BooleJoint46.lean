import Std

/- Exact scalar identities underlying the two-parameter quadratic Blaschke
   asymptotic. The analytic pressure and uniform excursion estimates are in
   the manuscript, not asserted as formalized here. -/
namespace BooleJoint46

def numG (p q v : Rat) := 1-(p-q)*v-p*q*v*v

theorem discriminant (p q : Rat) : (p+q)^2 = (p-q)^2+4*p*q := by grind

theorem multiplier_radius (p q : Rat) :
    (1+p*q+p*p)+(1+p*q+q*q)-2=(p+q)^2 := by grind

theorem speed_factor (p q v : Rat) : numG p q v = (1-p*v)*(1+q*v) := by
  unfold numG
  grind

theorem fixed_pos (p q b : Rat) (h : p*b=1) :
    p*q*b*b+(p-q)*b=1 := by grind

theorem fixed_neg (p q b : Rat) (h : q*b=1) :
    p*q*b*b-(p-q)*b=1 := by grind

theorem paired_inverse_root (lam a y u v : Rat)
    (hu : lam*u*u+(a-y)*u=1) (hp : lam*u*v=1) :
    lam*v*v-(a-y)*v=1 := by grind

-- If u-v=G(u) and G(x)=numG(x)/x, then
-- G(v)/G(u) = lambda+1/(u*v), lambda=1+p*q.
theorem speed_step (p q u v : Rat)
    (h : u*u-u*v = numG p q u) :
    u*u*numG p q v = ((1+p*q)*u*v+1)*numG p q u := by
  unfold numG at *
  grind

-- The exact cancellation yielding the coefficient Q in the large-run
-- density defect; no lower bound on P/Q is needed.
theorem density_cleared (p q t b : Rat) (hb : p*b=1) :
    p*q*(b-t)*(1+q*t) = q*numG p q t := by
  unfold numG
  grind

-- If alphaPlus and alphaMinus are the two initial holes, their combined
-- unnormalized length is (p+q)/lambda before the small secondary deficit.
theorem hole_sum (p q lam alphaPlus alphaMinus : Rat)
    (h1 : lam*alphaPlus=q) (h2 : lam*alphaMinus=p) :
    lam*(alphaPlus+alphaMinus)=p+q := by grind

-- Algebraic version of the logarithmic coefficient after dividing the
-- entropy expansion by its constant H.
theorem entropy_coeff (H invH : Rat) (h : H*invH=1) :
    H*(3*invH*invH)-3*invH=0 := by grind

#print axioms discriminant
#print axioms multiplier_radius
#print axioms speed_factor
#print axioms fixed_pos
#print axioms fixed_neg
#print axioms paired_inverse_root
#print axioms speed_step
#print axioms density_cleared
#print axioms hole_sum
#print axioms entropy_coeff
end BooleJoint46
