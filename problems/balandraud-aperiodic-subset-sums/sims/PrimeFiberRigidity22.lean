import Lean
namespace PrimeFiberRigidity22

/-- The arithmetic obstruction from a monotone fibre chain when at most one
    fibre has size exceeding 2g/3. Unlike the earlier uncapped bound, the
    minimum accounts for Cauchy--Davenport truncation at the prime g. -/
theorem fourOrMore (g r b N total : Int)
    (hr : 2 <= r) (hrg : r < g) (hb : 3*b <= 2*g)
    (hchain : 2*N-r+3*min (r-1) (g-b)+1 <= total)
    (hdouble : total <= 2*N+1) : False := by
  by_cases h : r-1 <= g-b
  · rw [Int.min_eq_left h] at hchain
    omega
  · rw [Int.min_eq_right (by omega : g-b <= r-1)] at hchain
    omega

/-- A symmetric projection with exactly three points has fibre sizes b,a,b,
    where a is odd. The five distinct sum coordinates force a strict
    excess over 2(a+2b)+1 unless all three fibres are singletons. -/
theorem threeSymmetric (g a b : Int)
    (hg : 11 <= g) (ha : 1 <= a) (hag : a < g)
    (hb : 1 <= b) (hbg : 3*b <= 2*g) (hodd : a % 2 = 1)
    (hne : a ≠ 1 ∨ b ≠ 1) :
    2*(a+2*b)+1 < 2*min g (2*b-1) + 2*min g (a+b-1) + min g (2*max a b-1) := by
  by_cases hab : a <= b
  · rw [Int.max_eq_right hab]
    by_cases h1 : 2*b-1 <= g
    · rw [Int.min_eq_right h1, Int.min_eq_right (by omega : a+b-1 <= g)]
      have hb2 : 2 <= b := by rcases hne with h | h <;> omega
      omega
    · rw [Int.min_eq_left (by omega : g <= 2*b-1)]
      by_cases h2 : a+b-1 <= g
      · rw [Int.min_eq_right h2]
        omega
      · rw [Int.min_eq_left (by omega : g <= a+b-1)]
        omega
  · rw [Int.max_eq_left (by omega : b <= a)]
    by_cases h1 : 2*a-1 <= g
    · rw [Int.min_eq_right h1, Int.min_eq_right (by omega : 2*b-1 <= g), Int.min_eq_right (by omega : a+b-1 <= g)]
      omega
    · rw [Int.min_eq_left (by omega : g <= 2*a-1)]
      by_cases h2 : a+b-1 <= g
      · rw [Int.min_eq_right h2, Int.min_eq_right (by omega : 2*b-1 <= g)]
        omega
      · rw [Int.min_eq_left (by omega : g <= a+b-1)]
        by_cases h3 : 2*b-1 <= g
        · rw [Int.min_eq_right h3]
          omega
        · rw [Int.min_eq_left (by omega : g <= 2*b-1)]
          omega

#print axioms fourOrMore
#print axioms threeSymmetric
end PrimeFiberRigidity22
