import Std

set_option maxHeartbeats 4000000

namespace EllipseCutoff90

-- Use the angular coordinates q,p and ell=1/a^2. The scaled radicands
-- B_i are ell times the four original radicands.
theorem pair_radical_14 (l q p : Rat) :
    l*(q+p)^2+(1-q*p)^2 - (l*(1+q*p)^2+(q-p)^2) =
      (1-l)*(1-q^2)*(1-p^2) := by grind

theorem pair_radical_23 (l q p : Rat) :
    l*(q-p)^2+(1+q*p)^2 - (l*(1-q*p)^2+(q+p)^2) =
      (1-l)*(1-q^2)*(1-p^2) := by grind

theorem numerator_pair_14 (q p : Rat) :
    (q+p)-(1+q*p)=-(1-q)*(1-p) := by grind

theorem numerator_pair_23 (q p : Rat) :
    (1-q*p)-(q-p)=(1-q)*(1+p) := by grind

-- Cross-multiplied cancellation-free normalized numerator, with abstract
-- inverse powers f3,f4 and first divided differences d14,d23.
theorem normalized_pair (l q p f3 f4 d14 d23 : Rat) :
    let delta := (1-l)*(1-q^2)*(1-p^2)
    let f1 := f4+delta*d14
    let f2 := f3+delta*d23
    (1+q)*((q+p)*f1-(q-p)*f2+(1-q*p)*f3-(1+q*p)*f4) =
      (1-q^2)*(-(1-p)*f4+(1+p)*f3+
        (1+q)*(1-l)*(1-p^2)*((q+p)*d14-(q-p)*d23)) := by
  dsimp
  grind

-- Rationalization of the first inverse-three-halves divided difference.
theorem first_difference (X Y : Rat) :
    (Y^3-X^3)*(X+Y)=(Y^2-X^2)*(X^2+X*Y+Y^2) := by grind

-- Angular derivative criterion, in cross-multiplied form, avoiding division.
-- At a physical root R_q<0, R_ell+q R_q/(2 ell)>0, and
-- R_q q'+R_ell=0 imply 2 ell q'>q.
theorem directional_sign (l q qp rq rell : Rat)
    (hl : 0 < l) (hr : rq < 0)
    (hdir : 0 < 2*l*rell+q*rq) (himp : rq*qp+rell=0) :
    q < 2*l*qp := by
  by_cases hn : q < 2*l*qp
  · exact hn
  · have hnon : 0 <= q-2*l*qp := by grind
    have hneg : 0 <= -rq := by grind
    have hprod := Rat.mul_nonneg hnon hneg
    have heq : 2*l*rell+q*rq = (q-2*l*qp)*rq := by grind
    grind

-- Exact interval coverage endpoints.
theorem large_square_physical : (33/256 : Rat)*(5/2)^2 < 1 := by decide +kernel

theorem threshold_covered :
    (606/4096 : Rat)*(260011967505960/100000000000000)^2 > 1 := by decide +kernel

theorem overlap_exact : (264/2048 : Rat) = 528/4096 := by decide +kernel

-- Exact positive-part moment identities for an increasing affine segment
-- restricted to a final interval of relative length f. The normalized
-- affine density there is q*(t-(1-f))/f. Multiplying both sides by f
-- avoids division. The two polynomial primitives are encoded explicitly.
theorem positive_mass (f q : Rat) :
    q*((1^2-(1-f)^2)/2-(1-f)*(1-(1-f))) = q*f^2/2 := by grind

theorem positive_first_centered (f q : Rat) :
    q*((1^3-(1-f)^3)/3-(1-f)*(1^2-(1-f)^2)/2 -
      ((1^2-(1-f)^2)/2-(1-f)*(1-(1-f)))/2) =
      q*f^2/2*(1/2-f/3) := by grind

-- Algebra behind the a posteriori sup-norm residual estimate.
theorem residual_rearrange (E R rho : Rat) (h : E <= R+rho*E) :
    (1-rho)*E <= R := by grind

#print axioms pair_radical_14
#print axioms pair_radical_23
#print axioms numerator_pair_14
#print axioms numerator_pair_23
#print axioms normalized_pair
#print axioms first_difference
#print axioms directional_sign
#print axioms large_square_physical
#print axioms threshold_covered
#print axioms overlap_exact
#print axioms positive_mass
#print axioms positive_first_centered
#print axioms residual_rearrange
end EllipseCutoff90
