import Std
namespace C4HighLine92

/-- High-high cells plus low-line mass give a squared line-count bound. -/
theorem square_cover (m e h1 h2 : Int) (H : m ≤ h1*h2+e) :
    4*m ≤ (h1+h2)^2+4*e := by
  by_cases hs : 0 ≤ h1-h2
  · have H' := Int.mul_nonneg hs hs
    grind
  · have hs' : 0 ≤ h2-h1 := by omega
    have H' := Int.mul_nonneg hs' hs'
    grind

/-- The rational high-line chord, with a=53/100. All variables are integers. -/
theorem high_line_chord (n m h e : Int)
    (_hn : 0 ≤ n) (hh : 0 ≤ h ∧ h ≤ 2*n) (he : 0 ≤ e)
    (hm : 2809*n*n ≤ 10000*m) (hc : 4*m ≤ h*h+4*e) :
    10600*m+5618*n*n ≤ 8109*n*h+30600*e := by
  by_cases H : 53*n ≤ 50*h
  · have H' := Int.mul_nonneg (show 0 ≤ 50*h-53*n by omega) (show 0 ≤ 2*n-h by omega)
    grind
  · have H' := Int.mul_nonneg hh.1 (show 0 ≤ 53*n-50*h by omega)
    grind

/-- Two positive shifted polynomials provide the exact rational asymptotic certificate. -/
theorem positive_limit (z : Int) (hz : 0 ≤ z) :
    0 < 28109*(z+3379)^2-106818*1000*(z+3379)+40000*1000^2 := by
  have h2 := Int.mul_nonneg hz hz
  grind

theorem lower_density (z : Int) (hz : 0 ≤ z) :
    0 < 7191*(z+3379)^2-27191*1000*(z+3379)+10000*1000^2 := by
  have h2 := Int.mul_nonneg hz hz
  grind

#print axioms square_cover
#print axioms high_line_chord
#print axioms positive_limit
#print axioms lower_density
end C4HighLine92
