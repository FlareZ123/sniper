import Std

namespace DirectWidth13

-- Direct progression minor arcs: squared type II saving is r, not r-2*d.
def uniformSchedule (d b r t h : Rat) : Prop :=
  0 < d ∧ 0 < b ∧ b < d ∧ 2*b < r ∧
  2*d+2*r+b < 1 ∧ r+b < 1 ∧ d+r+b < t ∧
  t < h ∧ 2*d+r < h ∧ 2*t < 999/1000 ∧
  b < 1/1000 ∧ 198*h < 999/1000 ∧ 170*h < (999/1000 : Rat)/2 ∧
  230*(2*d+r+t+d/100) < (1036/10000 : Rat)*(999/1000-170*h) ∧
  5*d < 1/13

theorem effective_schedule : uniformSchedule (1/13200) (51/100/13200) (104/100/13200) (256/100/13200) (306/100/13200) := by
  unfold uniformSchedule
  decide +kernel

theorem ineffective_schedule : uniformSchedule (1/7400) (1/100/7400) (4/100/7400) (106/100/7400) (206/100/7400) := by
  unfold uniformSchedule
  decide +kernel

-- Weighted hybrid Montgomery density, with d the width exponent,
-- e the major-arc exponent and slack, z the exponent of the q*theta
-- denominator, a the primitive conductor exponent, and v=1-Re rho.
-- F is the exponent after multiplying by 1+v.
def F (d e a z v : Rat) : Rat :=
  (2*a+d+2*e-z/2)*3*v - (1/2-1/10000)*a*(1+v) - (1+d-2*e)*v*(1+v)

def F0 (d a v : Rat) : Rat :=
  (2*a+d)*3*v - a*(1+v)/2 - (1+d)*v*(1+v)

def gap (d : Rat) : Rat := 1-(363/50)*d

def c : Rat := 231/247800

theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  rcases (show 0 ≤ x ∨ x ≤ 0 by grind) with h | h
  · have hh := Rat.mul_nonneg h h
    grind
  · have hh := Rat.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -x by grind)
    grind

theorem quadratic_certificate (v : Rat) :
    1652*(413*v^2-287*v+50) = (826*v-287)^2+231 := by grind

theorem quadratic_lower (v : Rat) : (231 : Rat)/1652 ≤ 413*v^2-287*v+50 := by
  have h := quadratic_certificate v
  have hs := sq_nonneg (826*v-287)
  grind

theorem full_endpoint_identity (d v : Rat) :
    -gap d*v*(1+v)-F0 d (2*d) v = d*(413*v^2-287*v+50)/50 := by
  unfold gap F0
  grind

theorem full_endpoint (d v : Rat) (hd : 0 < d) (_hv : 0 ≤ v) (hv2 : v ≤ 1/2) :
    F0 d (2*d) v ≤ (-gap d*v-c*(2*d))*(1+v) := by
  have h := full_endpoint_identity d v
  have h1 := Rat.mul_nonneg (show 0 ≤ d by grind) (show 0 ≤ 413*v^2-287*v+50-231/1652 by have := quadratic_lower v; grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ d by grind) (show 0 ≤ 1/2-v by grind)
  unfold c
  grind

theorem direct_density_schedule (d e : Rat) (hd : 0 < d) (hu : d < 50/363)
    (he : 0 < e) (hed : e ≤ d) (he1 : 100*e ≤ gap d)
    (he2 : 100*e ≤ 1/2-(7/2)*d) :
    2*d+2*e < 1 ∧ 0 < 1+d-2*e ∧ 2*(d+2*e) < 1+d-2*e ∧
    (7/2)*d+4*e-1/2+(3*d)/10000 < 0 ∧ (1/10000 : Rat) < c/4 := by
  unfold gap at he1
  unfold c
  grind

theorem perturbed_full (d e z v : Rat) (hd : 0 < d) (hu : d < 50/363)
    (he : 0 ≤ e) (hed : e ≤ d) (he1 : 100*e ≤ gap d)
    (hz : 0 ≤ z) (hz2 : z ≤ e) (hv : 0 ≤ v) (hv2 : v ≤ 1/2) :
    F d e (2*d+z) z v ≤ (-gap d*v/2-(c/4)*(2*d+z))*(1+v) := by
  have hb := full_endpoint d v hd hv hv2
  have hdif : F d e (2*d+z) z v-F0 d (2*d) v ≤
      ((25/2)*e*v+(2*d+z)/10000)*(1+v) := by
    have h1 := Rat.mul_nonneg (show 0 ≤ e-z by grind) hv
    have h2 := Rat.mul_nonneg hz (show 0 ≤ 1+v by grind)
    have h3 := Rat.mul_nonneg he (sq_nonneg v)
    unfold F F0
    grind
  have hg := Rat.mul_nonneg (show 0 ≤ gap d/2-(25/2)*e by grind) (Rat.mul_nonneg hv (show 0 ≤ 1+v by grind))
  have h1 := Rat.mul_nonneg (show 0 ≤ c/4-(1/10000 : Rat) by unfold c; grind) (Rat.mul_nonneg (show 0 ≤ 2*d+z by grind) (show 0 ≤ 1+v by grind))
  have h2 := Rat.mul_nonneg (show 0 ≤ c by unfold c; grind) (Rat.mul_nonneg (show 0 ≤ 2*d-(2*d+z)/2 by grind) (show 0 ≤ 1+v by grind))
  grind

theorem perturbed_zero (d e z v : Rat) (hd : 0 < d) (hu : d < 50/363)
    (_he : 0 ≤ e) (he1 : 100*e ≤ gap d) (hz : 0 ≤ z) (hv : 0 ≤ v) :
    F d e 0 z v ≤ (-gap d*v/2)*(1+v) := by
  have h1 := Rat.mul_nonneg hz hv
  have h2 := Rat.mul_nonneg hv (show 0 ≤ -gap d/2-(2*d+8*e-1) by unfold gap at *; grind)
  have h3 := Rat.mul_nonneg (sq_nonneg v) (show 0 ≤ 1+d-2*e-gap d/2 by unfold gap at *; grind)
  unfold F
  grind

theorem weighted_bin_margin (d e a z v : Rat) (hd : 0 < d) (hu : d < 50/363)
    (he : 0 ≤ e) (hed : e ≤ d) (he1 : 100*e ≤ gap d)
    (hz : 0 ≤ z) (hz2 : z ≤ e) (ha : 0 ≤ a) (ha2 : a ≤ 2*d+z)
    (hv : 0 ≤ v) (hv2 : v ≤ 1/2) :
    F d e a z v ≤ (-gap d*v/2-(c/4)*a)*(1+v) := by
  have h0 := perturbed_zero d e z v hd hu he he1 hz hv
  have h1 := perturbed_full d e z v hd hu he hed he1 hz hz2 hv hv2
  have hmul0 := Rat.mul_nonneg (show 0 ≤ 2*d+z-a by grind)
    (show 0 ≤ (-gap d*v/2)*(1+v)-F d e 0 z v by grind)
  have hmul1 := Rat.mul_nonneg ha
    (show 0 ≤ (-gap d*v/2-(c/4)*(2*d+z))*(1+v)-F d e (2*d+z) z v by grind)
  apply Rat.le_of_mul_le_mul_left (c := 2*d+z) _ (by grind)
  unfold F at *
  grind

-- Local character-support dimension: the loss comes only from the
-- prime-power exponent of the major denominator beyond that in q.
theorem excess_exponent (j v r : Nat) (h : j ≤ v+r) : j-min j v ≤ r := by omega

theorem progression_cross_vanish (p v j h l : Nat) (hj : j ≤ v) :
    (p^v*h*l) % p^j = 0 := by
  have hp : p^v = p^j * p^(v-j) := by
    rw [← Nat.pow_add]
    congr 1
    omega
  rw [hp]
  simp [Nat.mul_assoc]

#print axioms effective_schedule
#print axioms ineffective_schedule
#print axioms quadratic_certificate
#print axioms quadratic_lower
#print axioms full_endpoint_identity
#print axioms full_endpoint
#print axioms direct_density_schedule
#print axioms perturbed_full
#print axioms perturbed_zero
#print axioms weighted_bin_margin
#print axioms excess_exponent
#print axioms progression_cross_vanish

end DirectWidth13
