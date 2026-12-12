import Std

namespace HeatLocalization66

-- All declarations below are scalar rational certificates, not analytic theorems.
-- The factor 2/25 comes from (R/2)/((5R/2)^2+u^2).
theorem anchor_denom (u2 r2 : Rat) (hu : 0 <= u2) :
    u2 + (25/4)*r2 <= (25/4)*(u2+r2) := by grind

theorem near_constants :
    (9/8 : Rat)*(9/8) <= 2 /\
    (8/7 : Rat)*(8/7)*(8/7)*(8/7) <= 2 /\
    (2 : Rat)*(9/8) <= 3 := by grind

theorem cutoff_constants :
    (30/16 : Rat) <= 2 /\ (60/4 : Rat) <= 15 /\
    (2 : Rat)+2*3 <= 8 /\ (10 : Rat)+8*3+15*5 <= 110 := by grind

theorem near_far (s t d : Rat) (hst : s <= t+d) (hfar : t/8 < d) :
    s < 9*d := by grind

theorem velocity_constants :
    (3/2 : Rat)*9*2 = 27 /\ (2 : Rat)*2*3 = 12 /\
    (2 : Rat)*(27+6)=66 /\ (4 : Rat)*81=324 := by grind

theorem upper_pair_identity (vi vj wi wj di dj dx : Rat) :
    (vi*di-vj*dj)*dx-(wi-wj)*(vi-vj) =
    vi*(di-dj)*dx+(vi-vj)*(dj*dx-(wi-wj)) := by grind

theorem loss_identity (v S : Rat) :
    (1+2*v*v*S)*(1+2*v*v*S)-8*v*v*S =
    (1-2*v*v*S)*(1-2*v*v*S) := by grind

theorem pair_cost_constants :
    (110 : Rat)*2*2*2*2 = 1760 /\
    (2 : Rat)*(20+10)*2=120 /\ (2 : Rat)*20*2=80 /\
    (324 : Rat)+120+80=524 := by grind

-- eps = 8 sqrt(M), eta=1/8.
theorem height_absorb (A eps D N C2 Vp : Rat)
    (hd : 0 <= D) (hs : A*eps <= 1/4)
    (hv : Vp <= -(1-A*eps-1/4)*D+C2*N) :
    Vp <= -D/2+C2*N := by
  have h := Rat.mul_nonneg (show 0 <= 1/4-A*eps by grind) hd
  grind

theorem weighted_cutoff (N Nl V tau c A : Rat)
    (hn : 0 <= N) (hv : V <= A*N) (hc : 0 <= c)
    (hs : c*A <= 1/2) (ht : N-Nl <= tau) :
    N/2 <= Nl-c*V+tau := by
  have h1 := Rat.mul_nonneg hc (show 0 <= A*N-V by grind)
  have h2 := Rat.mul_nonneg hn (show 0 <= 1/2-c*A by grind)
  grind

theorem derivative_elimination (N Nlp Vp D C1 C2 eps : Rat)
    (he : 0 <= eps) (hn : -C1*N-eps*D <= Nlp)
    (hv : Vp <= -D/2+C2*N) :
    -(C1+2*eps*C2)*N <= Nlp-2*eps*Vp := by
  have h := Rat.mul_nonneg he (show 0 <= -D/2+C2*N-Vp by grind)
  grind

theorem differential_localization (N F C3 Fp : Rat)
    (hc : 0 <= C3) (hn : N/2 <= F) (hp : -C3*N <= Fp) :
    -(2*C3)*F <= Fp := by
  have h := Rat.mul_nonneg hc (show 0 <= 2*F-N by grind)
  grind

theorem endpoint_contradiction (tau delta e F0 : Rat)
    (he : 0 <= e) (hf : delta/2 <= F0)
    (ht : tau < (delta/2)*e) (hg : F0*e <= tau) : False := by
  have h := Rat.mul_nonneg he (show 0 <= F0-delta/2 by grind)
  grind

#print axioms anchor_denom
#print axioms near_constants
#print axioms cutoff_constants
#print axioms near_far
#print axioms velocity_constants
#print axioms upper_pair_identity
#print axioms loss_identity
#print axioms pair_cost_constants
#print axioms height_absorb
#print axioms weighted_cutoff
#print axioms derivative_elimination
#print axioms differential_localization
#print axioms endpoint_contradiction
end HeatLocalization66
