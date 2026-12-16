import Std
namespace HorizontalLaguerre64

-- At a zero of cosine and with the free real intercept chosen as zero,
-- F=-c sin, F'=0, F''=(c-2b) sin.
theorem horizontal_laguerre (b c s : Rat) (hs : s*s=1) :
    -( (-c*s) * ((c-2*b)*s)) = -c*(2*b-c) := by grind

theorem negative_when_ratio (b r : Rat) (hb : b != 0)
    (hr0 : 0 < r) (hr2 : r < 2) : -(b*r)*(2*b-b*r) < 0 := by
  have hbs : 0 < b*b := by
    by_cases h : 0 < b
    · exact Rat.mul_pos h h
    · have h' : 0 < -b := by grind
      have hh := Rat.mul_pos h' h'
      grind
  have hr : 0 < r*(2-r) := Rat.mul_pos hr0 (by grind)
  have hh := Rat.mul_pos hbs hr
  grind

theorem offset_window (d eta : Rat) (h1 : d-1 < eta) (h2 : eta < d+1) :
    0 < 1-eta+d ∧ 1-eta+d < 2 := by grind

-- Every d<=0 admits a nonpositive offset in the expanded open window.
theorem nonpositive_offset (d : Rat) (hd : d <= 0) :
    d <= 0 ∧ d-1 < d ∧ d < d+1 := by grind

#print axioms horizontal_laguerre
#print axioms negative_when_ratio
#print axioms offset_window
#print axioms nonpositive_offset
end HorizontalLaguerre64
