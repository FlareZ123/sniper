import Std

namespace PositiveNewtonian52

-- The variables a,b stand for reciprocal exponents 1/p,1/tau.
-- These lemmas check algebraic exponent bookkeeping, not real-power estimates.
theorem criticalExponent (m s a b : Rat) (h : m*b=m*a+s) :
    m-1+s-m*b=m-1-m*a := by grind

theorem endpointLogGap (m s a b : Rat) (hm : 0 < m) (hs : 0 < s)
    (h : m*b=m*a+s) : a < b := by
  by_cases hba : b ≤ a
  · have hh := Rat.mul_le_mul_of_nonneg_left hba (show 0 ≤ m by grind)
    grind
  · grind

theorem exponentInterpolation (m s a b t : Rat) (hm : m ≠ 0)
    (h : m*b=m*a+s) (ht : m*(1-a)*t=s) :
    b=(1-t)*a+t := by
  have he : m*(b-((1-t)*a+t))=0 := by grind
  have hzero := Rat.mul_eq_zero.mp he
  rcases hzero with hz | hz
  · exact False.elim (hm hz)
  · grind

theorem crossover (m s tau : Rat) :
    m*(1-tau)+((m-1+s)*tau-m)=(s-1)*tau := by grind

theorem sharpSeparated (m s a b beta : Rat) (h : m*b=m*a+s)
    (hb : beta=m-1-m*a) :
    m-1+s-m*b-beta=0 := by grind

theorem bmoExponent (m s b : Rat) (h : m*b=s) :
    m-1+s-m*b=m-1 := by grind

theorem subcriticalS1Tau (m a b : Rat) (hm : 0 < m)
    (ha : m-1 < m*a) (h : m*b=m*a+1) : 1 < b := by
  by_cases hba : b ≤ 1
  · have hh := Rat.mul_le_mul_of_nonneg_left hba (show 0 ≤ m by grind)
    grind
  · grind

theorem fourthMomentBound (n : Rat) (hn : 0 ≤ n) :
    3*n*n/4-3*n/8 ≤ n*n := by
  have hn2 := Rat.mul_nonneg hn hn
  grind

-- Exact disjointness of frequency windows used by the positive square construction.
theorem separatedWindows (u v : Nat) (hu : 0 < u) (hv : 10*u ≤ v) :
    2*u < v-u ∧ v+u ≤ 2*v ∧ 0 < v-u := by omega

-- Base-R uniqueness with signed coefficients of magnitude strictly below R.
-- This is the actual non-collision fact needed when expanding fourth moments.
def digitEval (R : Int) : List Int -> Int
  | [] => 0
  | c :: cs => c + R*digitEval R cs

theorem noLacunaryCancellation (R : Int) (hR : R ≠ 0) (cs : List Int)
    (hsmall : ∀ c ∈ cs, c.natAbs < R.natAbs)
    (hz : digitEval R cs = 0) : ∀ c ∈ cs, c = 0 := by
  induction cs with
  | nil => simp
  | cons a as ih =>
    have he : a + R*digitEval R as = 0 := hz
    have hd : R ∣ a := ⟨-digitEval R as, by grind⟩
    have ha := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (hsmall a (by simp))
    have htail : digitEval R as = 0 := by
      have hm : R*digitEval R as = 0 := by grind
      exact (Int.mul_eq_zero.mp hm).resolve_left hR
    have hs : ∀ c ∈ as, c.natAbs < R.natAbs := by
      intro c hc
      exact hsmall c (by simp [hc])
    intro c hc
    simp only [List.mem_cons] at hc
    rcases hc with hca | hcs
    · simpa [hca] using ha
    · exact ih hs htail c hcs

#print axioms criticalExponent
#print axioms endpointLogGap
#print axioms exponentInterpolation
#print axioms crossover
#print axioms sharpSeparated
#print axioms bmoExponent
#print axioms subcriticalS1Tau
#print axioms fourthMomentBound
#print axioms separatedWindows
#print axioms noLacunaryCancellation

end PositiveNewtonian52
