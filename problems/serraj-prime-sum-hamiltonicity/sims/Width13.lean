import Std

namespace Width13

-- All rates here are exponents of k, not integer rounded parameters.
def schedule (d b r t h : Rat) : Prop :=
  0 < d ∧ 0 < b ∧ b < d ∧
  2 * (d+b) < r ∧ d+r+b < t ∧ t < h ∧ d+r < h ∧
  4*(1+d)/5+b < 1 ∧ b < 1/1000 ∧
  t < 999/1000 ∧ 198*h < 999/1000 ∧
  230*(d+r+t+d/100) < (1036/10000 : Rat)*(999/1000-170*h) ∧
  170*h < (999/1000 : Rat)/2 ∧
  5*d < 1/13

theorem effective_schedule : schedule (1/20000) (51/100/20000) (304/100/20000) (456/100/20000) (458/100/20000) := by
  unfold schedule
  decide +kernel

theorem ineffective_schedule : schedule (1/14200) (1/100/14200) (204/100/14200) (306/100/14200) (308/100/14200) := by
  unfold schedule
  decide +kernel

-- Exact lower bound for exp(2.31) from its degree-eight Taylor polynomial.
def taylor8 (x : Rat) : Rat := 1+x+x^2/2+x^3/6+x^4/24+x^5/120+x^6/720+x^7/5040+x^8/40320

theorem exp_231_lower : 10 < taylor8 (231/100) := by
  unfold taylor8
  decide +kernel

theorem zero_mass_margin : (0 : Rat) < 1/10000 - (8/1000000+2/1000000+1/1000000) := by decide +kernel
theorem cut_margin : (1/2 : Rat) - 12/10000 - 2/5 > 1/25 := by decide +kernel

-- v_p(gcd(D,q^2)) <= 2 v_p(gcd(D,q)).
theorem overlap_exponent (a v : Nat) : min a (2*v) ≤ 2*min a v := by omega

-- Both the major/minor and density tail power savings for the density-one range.
theorem typical_schedule (d : Rat) (_hd : 0 < d) (hu : d < 2/43) :
    let e := (1-(43/2)*d)/100
    let r := 2*d+e
    let t := 3*d+2*e
    let h := 3*d+3*e
    let x := 1+d-2*e
    0 < e ∧ 2*d < r ∧ d+r < t ∧ t < h ∧ d+r < h ∧
    (15/2)*h < x ∧ h < 1/5 ∧ t < x ∧ 4*(1+d)/5 < 1 := by
  dsimp
  grind

theorem montgomery_exponent (v : Rat) (hv : 1/5 ≤ v) : 18*v ≤ 15*v*(1+v) := by
  have h : 0 ≤ v*(5*v-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem aggregation (s A C N : Rat) (hs : 0 < s) (hA : 0 < A) :
    A*(s/A*C)*(N/s+1) = C*(N+s) := by
  grind

theorem parity_edge (m i j : Nat) : (2*i + (2*j+1) + 1)*m+1 = (i+j+1)*(2*m)+1 := by
  grind

#print axioms effective_schedule
#print axioms ineffective_schedule
#print axioms exp_231_lower
#print axioms zero_mass_margin
#print axioms cut_margin
#print axioms overlap_exponent
#print axioms typical_schedule
#print axioms montgomery_exponent
#print axioms aggregation
#print axioms parity_edge

end Width13
