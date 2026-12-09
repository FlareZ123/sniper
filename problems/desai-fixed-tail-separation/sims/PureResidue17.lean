import Std
namespace PureResidue17

-- The exact remainder after the linear approximation of f_h / ((h+1)z).
theorem betaLinearRemainder (h z : Rat) :
    (1-(2*h+2)*z) - (1-h*z)*(1-2*h*z)*(1+(h-2)*z) =
      (h*h-6*h)*z^2-2*h*h*(h-2)*z^3 := by
  grind

-- The numerator of the common-tail difference, through degree three.
theorem adjacentTwo (d : Rat) :
    d*(d+1)*(2*d-5)-(d+1)*(d+2)*(2*d-3) = -6*(d+1)*(d-1) := by
  grind

theorem adjacentThree (d : Rat) :
    d*(d+1)*(d+2)-(d+1)*(d+2)*(d+3) = -3*(d+1)*(d+2) := by
  grind

-- q H_1, with denominators cleared in the exact linear term.
theorem compactSecondNumerator (d C c u R : Int) :
    (d+2)*(2*C+2*d+6) + 2*c*(d+1)*(d+2) - 3*u*(d+1)*(d+2) +
      2*c*(C+2)*(d+2) + (d-1)*R =
    (d+2)*(2*(c+1)*(C+d+3)-3*u*(d+1))+(d-1)*R := by
  grind

-- Retaining the product d(d+2), rather than the two factors separately.
theorem productCRT (d C R S W k Z w : Int) (hd : d ≠ 0)
    (hZ : d*Z=(d+2)*W-S-R*(C+2))
    (hM : R*(C+2+d*k)+d*(d+2)*w=(d+2)*W-S) :
    Z=R*k+(d+2)*w := by
  apply Int.eq_of_mul_eq_mul_left hd
  grind

-- Closed expression for Z in the next-to-maximal common-tail case.
theorem nextTailZ (d c u v : Int) :
    (d+2)*(2*(c+1)*(2*d)-3*u*(d+1)+(d-4-2*c)) -
      (v*d-(12+6*c+6*u)) - (d-4-2*c)*(d-1) =
    d*((4*c+4)*d+8*c-3*d*u-9*u-v+11) := by
  grind

theorem reducedNextTailZ (d c u v : Int) :
    (4*c+4)*d+8*c-3*d*u-9*u-v+11 =
    (d+2)*(4*c+4-3*u)+(3-3*u-v) := by
  grind

-- The two small moduli implied by the full product condition at c=0.
theorem noTranspositionSmallModuli (d u v k w : Int) (he : d%2=0)
    (h : (d-4)*k+(d+2)*w = 4*d-3*d*u-9*u-v+11) :
    (v+3*u-3)%2=0 ∧ (d%6=4 → (v+3*u-3)%3=0) := by
  have h0 : 3-3*u-v = (d+2)*(k+w-4+3*u)-6*k := by grind
  constructor
  · have hd : d+2=2*(d/2+1) := by omega
    have hw : 3-3*u-v = 2*((d/2+1)*(k+w-4+3*u)-3*k) := by grind
    omega
  · intro hm
    have hd : d+2=6*(d/6+1) := by omega
    have hw : 3-3*u-v = 3*(2*(d/6+1)*(k+w-4+3*u)-2*k) := by grind
    omega

-- Six forbidden classes without using a numerical search over d.
theorem noTranspositionResidues (d u v k : Int)
    (hk : (k=1 ∧ 1≤v ∧ v≤5) ∨ (k=3 ∧ 2≤v ∧ v≤6))
    (hu : 12*u=k*(d+1)+19-2*v)
    (h2 : (v+3*u-3)%2=0)
    (h3 : d%6=4 → (v+3*u-3)%3=0) :
    d%24 ≠ 2 ∧ d%24 ≠ 4 ∧ d%24 ≠ 8 ∧ d%24 ≠ 16 ∧ d%24 ≠ 18 ∧ d%24 ≠ 22 := by
  have h34 (hm : d%24=4) : (v+3*u-3)%3=0 := h3 (by omega)
  have h316 (hm : d%24=16) : (v+3*u-3)%3=0 := h3 (by omega)
  have h322 (hm : d%24=22) : (v+3*u-3)%3=0 := h3 (by omega)
  rcases hk with ⟨hk,hl,hh⟩ | ⟨hk,hl,hh⟩ <;> subst k
  all_goals
    refine ⟨?_,?_,?_,?_,?_,?_⟩
    · intro hd; omega
    · intro hd; have := h34 hd; omega
    · intro hd; omega
    · intro hd; have := h316 hd; omega
    · intro hd; omega
    · intro hd; have := h322 hd; omega

theorem firstLatticeMargin (d z : Rat) (hd : 5≤d) (hz : 0≤z)
    (hm : 256*d^3*z≤1) : 70*d^2*(d+1)*z<1 := by
  have h0 : 0≤d := by grind
  have hnon : 0≤d^2*z := by
    simpa [Rat.pow_succ, Rat.pow_zero, Rat.one_mul] using Rat.mul_nonneg (Rat.mul_nonneg h0 h0) hz
  have h := Rat.mul_le_mul_of_nonneg_right (show 5*(d+1)≤6*d by grind) hnon
  grind

theorem secondLatticeMargin (d z : Rat) (hd : 5≤d) (hz : 0≤z)
    (hm : 262144*d^5*z≤1) : 65542*d^3*(d+1)*(d+2)*z<1 := by
  have hsq := Rat.mul_nonneg (show 0≤d by grind) (show 0≤d-5 by grind)
  have hfac : (d+1)*(d+2)≤2*d^2 := by grind
  have h0 : 0≤d := by grind
  have hnon : 0≤d^3*z := by
    simpa [Rat.pow_succ, Rat.pow_zero, Rat.one_mul] using Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg h0 h0) h0) hz
  have h := Rat.mul_le_mul_of_nonneg_right hfac hnon
  grind

end PureResidue17
#print axioms PureResidue17.betaLinearRemainder
#print axioms PureResidue17.adjacentTwo
#print axioms PureResidue17.adjacentThree
#print axioms PureResidue17.compactSecondNumerator
#print axioms PureResidue17.productCRT
#print axioms PureResidue17.nextTailZ
#print axioms PureResidue17.reducedNextTailZ
#print axioms PureResidue17.noTranspositionSmallModuli
#print axioms PureResidue17.noTranspositionResidues
#print axioms PureResidue17.firstLatticeMargin
#print axioms PureResidue17.secondLatticeMargin
