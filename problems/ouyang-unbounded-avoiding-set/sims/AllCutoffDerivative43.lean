import Std.Tactic

/- Scalar certificates for the differentiated convolution obstruction and
   the exponent-p, class-two group bounds. The real/complex analytic and
   group-theoretic lemmas are proved in the accompanying manuscript. -/
namespace AllCutoffDerivative43
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem rootBounds :
    (2:Rat)/5 < ((19:Rat)/30)^2 /\
    (((44:Rat)/7)/((1569:Rat)/400))*((31:Rat)/800) < (1:Rat)/16 := by
  grind

theorem centeredMoment (R : Rat) :
    1-R/5+(4*R/15)*(19/30) = 1-7*R/225 := by
  grind

theorem derivativeMargin :
    ((1569:Rat)/400)/((44:Rat)/7) >
      (1/2)*(1-7*((1569:Rat)/400)/225)+(167/35)*(31/800) := by
  grind

theorem derivativeInputs (R delta M : Rat)
    (hR : (1569:Rat)/400 <= R) (hd : delta <= 2-R/2)
    (hM : M <= 1-7*R/225) :
    delta <= (31:Rat)/800 /\
    M <= 1-7*((1569:Rat)/400)/225 := by
  grind

theorem phaseInterval (t L h : Rat)
    (ht : 4*L <= t) (hh : 8*L*h=t) :
    (2*h+1)*L <= t/2 := by
  grind

theorem phaseGap (t L p h gamma : Rat)
    (_hL : 0 < L) (_hp : 0 < p) (hh : 8*L*h=t)
    (hg : gamma*p^2=4*h^2) :
    gamma*(16*L^2*p^2)=t^2 := by
  have h1 := congrArg (fun x : Rat => x*x) hh
  grind

/-- The orthogonal central and quotient variance bounds are applied with
    k*gamma as the cleared spectral-gap coefficient. -/
theorem varianceCombination (a z v c : Rat)
    (ha : 0 < a) (hc : 0 <= c) (hmean : a <= 3*(z+v))
    (hz : c*z <= 24*a) (hv : c*v <= 6*a) :
    c <= 90 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hmean hc
  have h2 : c*a <= 90*a := by grind
  by_cases hn : c <= 90
  · exact hn
  · have h3 := Rat.mul_lt_mul_of_pos_right (show 90 < c by grind) ha
    grind

theorem cubeFromGap (k t L p gamma : Rat)
    (hk : 0 <= k) (_ht : 0 <= t) (hL : 0 <= L) (hp : 0 <= p)
    (hkeep : 2*k <= 3*t) (hgap : gamma*(16*L^2*p^2)=t^2)
    (hcost : k*gamma <= 90) :
    k^3 <= 3240*L^2*p^2 := by
  have hsq1 := Rat.mul_le_mul_of_nonneg_left hkeep (show 0 <= 2*k by grind)
  have hsq2 := Rat.mul_le_mul_of_nonneg_left hkeep (show 0 <= 3*t by grind)
  have hsq : 4*k^2 <= 9*t^2 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hsq hk
  have hp0 : 0 <= 16*L^2*p^2 := Rat.mul_nonneg
    (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hL)) (Rat.pow_nonneg hp)
  have h2 := Rat.mul_le_mul_of_nonneg_left hcost hp0
  have heq : (16*L^2*p^2)*(k*gamma) = k*t^2 := by grind
  rw [heq] at h2
  have h3 : k*t^2 <= 1440*L^2*p^2 := by grind
  have h4 : 4*k^3 <= 9*(k*t^2) := by grind
  grind

theorem classTwoDiameter (p r0 r1 : Nat) :
    (p-1)*r0+2*p*r1 <= 2*p*(r0+r1) := by
  have h := Nat.mul_le_mul_right r0 (show p-1 <= 2*p by omega)
  grind

theorem absorption : ((7:Rat)/6)^4 < 2 := by grind

/-- A word chosen from an arithmetic progression has expected Fourier
    contraction at most 3/4 when at least half the phases are good. -/
theorem progressionContraction (q : Rat) (hq : (1:Rat)/2 <= q) :
    (1-q)+q/2 <= (3:Rat)/4 := by grind

theorem fourContractions : ((3:Rat)/4)^4 < (1:Rat)/2 := by grind

theorem generalWordLength (w : Nat) (hw : 2 <= w) :
    2*(w-2)+2 = 2*w-2 := by omega

theorem progressionDiameterToSquare (k t p L C : Rat)
    (hk : 0 <= k) (hkeep : 6*k <= 7*t)
    (hdiam : k*t <= 42*C*p*L) :
    k^2 <= 49*C*p*L := by
  have h := Rat.mul_le_mul_of_nonneg_left hkeep hk
  grind

theorem strongerAbsorption : ((7:Rat)/6)^16 < 3^3 := by grind

theorem smallRankExponents :
    (1:Rat)/2 <= 3*3/16 /\
    (3:Rat)/4 = 3*4/16 /\
    (7:Rat)/8 <= 3*5/16 := by grind

theorem largeRankExponent (r : Nat) (hr : 6 <= r) :
    16 <= 3*r := by omega

theorem largePrimeExponent (r : Nat) (hr : 16 <= r) :
    16+2*r <= 3*r := by omega

#print axioms rootBounds
#print axioms centeredMoment
#print axioms derivativeMargin
#print axioms derivativeInputs
#print axioms phaseInterval
#print axioms phaseGap
#print axioms varianceCombination
#print axioms cubeFromGap
#print axioms classTwoDiameter
#print axioms absorption
#print axioms progressionContraction
#print axioms fourContractions
#print axioms generalWordLength
#print axioms progressionDiameterToSquare
#print axioms strongerAbsorption
#print axioms smallRankExponents
#print axioms largeRankExponent
#print axioms largePrimeExponent
end AllCutoffDerivative43
