import Std

namespace RibbonPoincare44

/-- The two relevant Cech coefficients of (a+b*x)*(x^-1+m*x^-2+n*x^-3). -/
def cup (m n a b : Int) : Int × Int := (a+m*b,m*a+n*b)

theorem kernel_equations (m n a b : Int) :
    cup m n a b = (0,0) ↔ a = -m*b ∧ (n-m*m)*b = 0 := by
  simp only [cup, Prod.mk.injEq]
  constructor
  · intro ⟨h1,h2⟩
    have he : a = -m*b := by grind
    subst a
    exact ⟨rfl, by grind⟩
  · intro ⟨h1,h2⟩
    subst a
    constructor <;> grind

theorem kernel_if_nonsquare (m n a b : Int) (h : n ≠ m*m)
    (hz : cup m n a b = (0,0)) : a = 0 ∧ b = 0 := by
  obtain ⟨ha,hb⟩ := (kernel_equations m n a b).mp hz
  have hn : n-m*m ≠ 0 := by omega
  have hb0 : b = 0 := (Int.mul_eq_zero.mp hb).resolve_left hn
  simp [hb0] at ha
  exact ⟨ha,hb0⟩

theorem kernel_if_square (m a b : Int) :
    cup m (m*m) a b = (0,0) ↔ a = -m*b := by
  rw [kernel_equations]
  simp

theorem nonzero_square_witness (m : Int) :
    cup m (m*m) (-m) 1 = (0,0) ∧ ((-m,1) : Int × Int) ≠ (0,0) := by
  constructor
  · exact (kernel_if_square m (-m) 1).mpr (by simp)
  · simp

/-- Degree dominance for a denominator recurrence of the series sum x^m*y^(m*m).
    The polynomial coefficients have q-degrees bounded by C; the smallest
    participating x-index i0 dominates every larger index i once m is large. -/
theorem degree_dominance (K C m i0 i c0 c : Int)
    (_hK : 0 ≤ K) (hC : 0 ≤ C) (hm : K+C+1 ≤ m)
    (_hi0 : 0 ≤ i0) (hlt : i0 < i) (hi : i ≤ K)
    (hc0 : 0 ≤ c0) (hc : c ≤ C) :
    c + (m-i)*(m-i) < c0 + (m-i0)*(m-i0) := by
  have hA : 1 ≤ i-i0 := by omega
  have hB : 0 ≤ 2*m-i-i0 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hA hB
  have hdiff : (m-i0)*(m-i0)-(m-i)*(m-i) = (i-i0)*(2*m-i-i0) := by grind
  have hbound : C < 2*m-i-i0 := by omega
  simp at hmul
  omega

#print axioms kernel_equations
#print axioms kernel_if_nonsquare
#print axioms kernel_if_square
#print axioms nonzero_square_witness
#print axioms degree_dominance
end RibbonPoincare44
