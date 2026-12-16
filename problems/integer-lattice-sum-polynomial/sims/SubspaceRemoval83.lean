import Std
namespace SubspaceRemoval83

/-- The rational tail-ratio inequality used for signed Walsh deviations. -/
theorem tail_ratio (F s T : Int) (hs : 1 ≤ s) (hF : s < F) (hT : F ≤ T) :
    (T-1)*(F-s)*(F+1) ≤ (T-s)*(F*F-1) := by
  have hp := Int.mul_nonneg (show 0 ≤ T-F by omega) (show 0 ≤ s-1 by omega)
  have hq := Int.mul_nonneg hp (show 0 ≤ F+1 by omega)
  grind

/-- Algebra for the truncated second-moment lower bound. -/
theorem moment_rearrange (T s V R : Int) (hs : 1 ≤ s)
    (hT : 1 < T) (hV : T ≤ V) (hR : (T-1)*R ≤ (T-s)*(V-1)) :
    s ≤ V-R := by
  have hp := Int.mul_nonneg (show 0 ≤ s-1 by omega) (show 0 ≤ V-T by omega)
  have he : 0 ≤ (T-1)*(V-R-s) := by grind
  have hpT : 0 < T-1 := by omega
  by_cases hh : 0 ≤ V-R-s
  · omega
  · have hn := Int.mul_neg_of_pos_of_neg hpT (show V-R-s < 0 by omega)
    omega

#print axioms tail_ratio
#print axioms moment_rearrange
end SubspaceRemoval83
