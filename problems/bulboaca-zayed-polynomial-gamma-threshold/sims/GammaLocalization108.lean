import GammaEnvelope108

/-! Rational algebra for the exact reduction of polynomial-Gamma
localization to the sparse monic, constant-one, linear-intermediate family.
The analytic comparison is proved separately in the manuscript. -/
namespace GammaLocalization108
open GammaEnvelope108

-- A sparse distribution with the same scaled slope realizes the fixed-mean
-- second-moment upper bound.
theorem matched_curvature (m b d l L mu nu : Rat)
    (hd : 0 ≤ d) (heq : d*(b-1)=m-1)
    (hmu : 1+l*(b-1) ≤ mu)
    (hnu : nu ≤ m*mu-(m-1)*(1-l))
    (hmatch : 1+L*(b-1)=mu) :
    curvature mu nu ≤ curvature mu (L*m*b+(1-L)) := by
  have hp := penalty_bound m b d l mu nu hd heq hmu hnu
  have he : curvature mu (L*m*b+(1-L)) = penalized m b d mu := by
    unfold curvature penalized parabola
    grind
  rw [he]
  exact hp

-- In the upper-mean regime, the base polynomial loses at most one unit
-- of scaled curvature per unit increase in the scaled slope.
theorem upper_mean_loss (m b l mu nu : Rat) (hm : 1 ≤ m)
    (hl : l ≤ 1) (hb : m ≤ 2*b) (hmu : b ≤ mu)
    (hnu : nu ≤ m*mu-(m-1)*(1-l)) :
    curvature mu nu ≤ curvature b (m*b)-(mu-b) := by
  have h := bare_bound m l mu nu hm hl hnu
  have hp := Rat.mul_nonneg (show 0 ≤ mu-b by grind)
    (show 0 ≤ mu+b-m by grind)
  unfold parabola curvature at *
  grind

-- The two inequalities from the curvature loss and trigamma change imply
-- the comparison of the normalized derivative signs.
theorem sign_comparison (fP fB mu b vP vB u : Rat)
    (hf : fP ≤ fB-(mu-b)) (hv : vB-(mu-b) ≤ vP) :
    fP-u-vP ≤ fB-u-vB := by grind

-- For a fixed s, the scaled log slope is strictly decreasing with
-- the nonnegative linear coefficient.
theorem sparse_coefficient_order (A C s z m : Rat)
    (hs : 0 < s) (hB : 0 < (m-1)*z-1) (hAC : A < C) :
    (m*z+C*s)*(1+z+A*s) < (m*z+A*s)*(1+z+C*s) := by
  have hp := Rat.mul_pos (Rat.mul_pos (show 0 < C-A by grind) hs) hB
  grind

-- Matching coefficient from the scaled slope equation.
theorem match_coefficient (m s z mu A : Rat)
    (h : A*s*(mu-1)=m*z-mu*(1+z)) :
    m*z+A*s=mu*(1+z+A*s) := by grind

-- If 2b>=m, the base slope is at least m/2; the crossover b<m-1
-- implies z<m-1.
theorem crossover (m b z : Rat) (_hm : 0 < m)
    (hb : b*(1+z)=m*z) (h : b < m-1) (hz : 0 ≤ z) :
    z < m-1 := by
  have h1 := Rat.mul_pos (show 0 < m-1-b by grind) (show 0 < 1+z by grind)
  grind

-- For large A, F=s^2 q' <= m(m-1)z/(1+z+A*s).
-- If A*s^2 >= m(m-1)z and s>=1, a slightly stronger convenient
-- hypothesis gives F<=s. We use the exact cross-multiplied hypothesis.
theorem large_coefficient_cutoff (m s z A P mu F : Rat)
    (hs : 0 ≤ s) (hz : 0 ≤ 1+z) (hP : P=1+z+A*s)
    (hcap : m*(m-1)*z ≤ A*s*s)
    (hF : F*P = m*(m-1)*z - mu*mu*P)
    (hP0 : 0 < P) :
    F ≤ s := by
  have hs0 := Rat.mul_nonneg hs hz
  have hsq : 0 ≤ mu*mu := by
    rcases (Rat.le_total : 0 ≤ mu ∨ mu ≤ 0) with h | h
    · exact Rat.mul_nonneg h h
    · have hp := Rat.mul_nonneg (show 0 ≤ -mu by grind) (show 0 ≤ -mu by grind)
      grind
  have hprod := Rat.mul_nonneg hsq (show 0 ≤ P by grind)
  have hsp : s*P = s*(1+z)+A*s*s := by rw [hP]; grind
  have hfp : F*P ≤ s*P := by grind
  by_cases hh : F ≤ s
  · exact hh
  · have hp := Rat.mul_pos (show 0 < F-s by grind) hP0
    have hex : (F-s)*P=F*P-s*P := by grind
    grind

#print axioms matched_curvature
#print axioms upper_mean_loss
#print axioms sign_comparison
#print axioms sparse_coefficient_order
#print axioms match_coefficient
#print axioms crossover
#print axioms large_coefficient_cutoff
end GammaLocalization108
