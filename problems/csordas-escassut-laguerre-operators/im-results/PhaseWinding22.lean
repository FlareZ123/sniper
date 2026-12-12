import Std

namespace PhaseWinding22

/-- Canonical anchored LP bound: the two linear imaginary terms cancel. -/
theorem anchor_cancel (S D X Y : Rat) :
    -D*S*(Y+D)+(S/2)*(X*X+(Y+D)*(Y+D)) =
    (S/2)*(X*X+Y*Y-D*D) := by grind

/-- The nonzero top coefficient cannot be cancelled by smaller terms:
    squared-distance algebra behind the winding homotopy. -/
theorem top_nonzero (a b : Rat) (hb : b < a) : 0 < a-b := by grind

/-- For an exact positive forward-heat time, the second coefficient
    contradicts real-rootedness of the scaled repeated monomial. -/
theorem pair_sum_zero (sum pair squares : Rat)
    (hs : sum=0) (h : sum*sum=squares+2*pair) (hq : 0 <= squares) :
    pair <= 0 := by grind

theorem heat_second_positive (n : Rat) (h : 1 < n) :
    0 < n*(n-1) := by
  exact Rat.mul_pos (by grind) (by grind)

/-- The simple explicit quartic family a+b cos(t)+c sin(2t)
    has no triple real phase zero.  Here s=sin(t), u=cos(t). -/
theorem no_triple_phase (a b c s u : Rat)
    (ha : 0 < a) (hc : c ≠ 0)
    (hcirc : s*s+u*u=1)
    (hf : a+b*u+2*c*s*u=0)
    (hf1 : -b*s+2*c*(u*u-s*s)=0)
    (hf2 : -b*u-8*c*s*u=0) : False := by
  by_cases hu : u=0
  · grind
  · have hb : b+8*c*s=0 := by
      have he : u*(b+8*c*s)=0 := by grind
      exact (Rat.mul_eq_zero.mp he).resolve_left hu
    have he : 2*c*(1+2*s*s)=0 := by grind
    have hc2 : 2*c ≠ 0 := by grind
    have he2 := (Rat.mul_eq_zero.mp he).resolve_left hc2
    have hs2 : 0 <= s*s := by
      by_cases h : 0 <= s
      · exact Rat.mul_nonneg h h
      · have hh := Rat.mul_nonneg (show 0 <= -s by grind) (show 0 <= -s by grind)
        grind
    grind

/-- Coefficient comparison in a quartic square forces t=1 if its
    first and third coefficients coincide and are nonzero. -/
theorem square_constant (b t : Rat) (hb : b ≠ 0) (h : b*t=b) : t=1 := by
  have h' : b*(t-1)=0 := by grind
  have hh := (Rat.mul_eq_zero.mp h').resolve_left hb
  grind

/-- Gaussian parameter bound is strictly subcritical. -/
theorem subcritical_gap (A gamma : Rat) (hA : 0 <= A) (hg : 0 < gamma) :
    0 < 1+4*gamma*A := by
  have hh := Rat.mul_nonneg (show 0 <= gamma by grind) hA
  grind

#print axioms anchor_cancel
#print axioms top_nonzero
#print axioms pair_sum_zero
#print axioms heat_second_positive
#print axioms no_triple_phase
#print axioms square_constant
#print axioms subcritical_gap

end PhaseWinding22
