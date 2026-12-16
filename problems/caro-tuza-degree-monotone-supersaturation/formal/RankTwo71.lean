import Lean

namespace RankTwo71

-- All declarations below are scalar cores; the graph incidence bridges
-- and finite graph enumeration are independently supplied in the manuscript.

theorem consecutiveNonnegative (j : Int) : 0 ≤ j * (j - 1) := by
  by_cases h : j ≤ 0
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h (by omega)
  · exact Int.mul_nonneg (by omega) (by omega)

theorem consecutiveLarge (j : Int) (h : j ≠ 0 ∧ j ≠ 1) : 2 ≤ j * (j - 1) := by
  rcases h with ⟨h0,h1⟩
  by_cases hn : j ≤ -1
  · have ha : 1 ≤ -j := by omega
    have hb : 2 ≤ 1 - j := by omega
    have hc := Int.mul_le_mul_of_nonneg_right ha (show 0 ≤ 1-j by omega)
    have he : (-j) * (1-j) = j * (j-1) := by
      simp [Int.mul_sub, Int.mul_neg, Int.mul_comm]
      omega
    simp at hc
    omega
  · have ha : 2 ≤ j := by omega
    have hb : 1 ≤ j-1 := by omega
    have hc := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ j by omega)
    simp at hc
    omega

theorem oddUnequalImpossible (j k z : Int) (hk : 1 ≤ k) (hz : 0 ≤ z)
    (h : k + j*(j+1) + z ≤ 2*j) : False := by
  have h0 := consecutiveNonnegative j
  simp [Int.mul_add,Int.mul_sub] at h h0
  omega

theorem oddStrictColors (j k z : Int) (hk : 1 ≤ k) (hz : 0 ≤ z)
    (h : k+j*(j+1)+z ≤ 2*j+2) : j=0 ∨ j=1 := by
  by_cases h0 : j=0
  · exact Or.inl h0
  by_cases h1 : j=1
  · exact Or.inr h1
  have hh := consecutiveLarge j ⟨h0,h1⟩
  simp [Int.mul_add,Int.mul_sub] at h hh
  omega

theorem evenUnequalImpossible (j z : Int) (hz : 0 ≤ z)
    (h : j*j+z+2 ≤ 2*j) : False := by
  have h1 := Int.sq_nonneg (j-1)
  simp [Int.pow_succ,Int.sub_mul,Int.mul_sub] at h1
  omega

theorem evenStrictColors (j z : Int) (hz : 0 ≤ z)
    (h : j*j+z ≤ 2*j) : j=0 ∨ j=1 ∨ j=2 := by
  have h0 := Int.sq_nonneg j
  simp [Int.pow_succ] at h0
  have hn : 0 ≤ j := by omega
  have ht : j ≤ 2 := by
    by_cases hj : j ≤ 2
    · exact hj
    have hh := Int.mul_le_mul_of_nonneg_left (show 3 ≤ j by omega) hn
    omega
  omega

theorem productLower (l h a : Int) (hl : a ≤ l) (hh : a ≤ h) :
    a*(l+h-a) ≤ l*h := by
  have hp := Int.mul_nonneg (show 0 ≤ l-a by omega) (show 0 ≤ h-a by omega)
  simp [Int.mul_sub,Int.mul_add,Int.mul_comm] at hp ⊢
  omega

theorem localStrictDefect (l h : Int) :
    l*h = l+h-1+(l-1)*(h-1) := by
  simp [Int.sub_mul,Int.mul_sub]
  omega

theorem evenSecondBudgetContradiction (M h1 h2 : Int) (_hM : 5 ≤ M)
    (h1lo : 3 ≤ h1) (h2lo : 3 ≤ h2) (h1hi : h1 ≤ M-2) (h2hi : h2 ≤ M-2) :
    2*M+2 < h1*(M-h1)+h2*(M+1-h2) := by
  have p1 := productLower h1 (M-h1) 2 (by omega) (by omega)
  have p2 := productLower h2 (M+1-h2) 3 (by omega) (by omega)
  have q1 : 2*(h1+(M-h1)-2) = 2*(M-2) := by omega
  have q2 : 3*(h2+(M+1-h2)-3) = 3*(M-2) := by omega
  rw [q1] at p1
  rw [q2] at p2
  omega

-- A71's general-r defect charge (scalar aggregation of the graph counts).
theorem defectCharge (r t m L E : Int) (hr : 2 ≤ r) (ht : 1 ≤ t)
    (hm : 0 ≤ m) (hL : 0 ≤ L) (hE : 0 ≤ E) (hEt : E ≤ t) :
    20*m*t+L*(t+E)+r*(4*m+2*E+(L*(t+E))/2)
      ≤ (20+4*r)*t*(m+L+E) := by
  -- Avoid nonlinear division in the graph proof by bounding twice the error.
  have hte : t+E ≤ 2*t := by omega
  have hLt : L*(t+E) ≤ 2*(L*t) := by
    calc
      L*(t+E) ≤ L*(2*t) := Int.mul_le_mul_of_nonneg_left hte hL
      _ = 2*(L*t) := by simp [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  have hhalf : L*(t+E)/2 ≤ L*t := by omega
  have hmt := Int.mul_le_mul_of_nonneg_left ht hm
  have hEt' := Int.mul_le_mul_of_nonneg_left ht hE
  simp at hmt hEt'
  have hh : 4*m+2*E+L*(t+E)/2 ≤ 4*(m*t)+2*(E*t)+L*t := by omega
  have hrr := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ r by omega)
  have hmterm : 20*m*t+L*(t+E)+r*(4*m+2*E+(L*(t+E))/2)
      ≤ 20*m*t+2*(L*t)+r*(4*(m*t)+2*(E*t)+L*t) := by omega
  have hLtn : 0 ≤ L*t := Int.mul_nonneg hL (show 0 ≤ t by omega)
  have hLm := Int.mul_nonneg (show 0 ≤ 18+3*r by omega) hLtn
  have hEtn : 0 ≤ E*t := Int.mul_nonneg hE (show 0 ≤ t by omega)
  have hEm := Int.mul_nonneg (show 0 ≤ 20+2*r by omega) hEtn
  have heq : (20+4*r)*t*(m+L+E) =
      (20*m*t+2*(L*t)+r*(4*(m*t)+2*(E*t)+L*t)) +
        (18+3*r)*(L*t)+(20+2*r)*(E*t) := by grind
  rw [heq]
  omega

#print axioms consecutiveNonnegative
#print axioms consecutiveLarge
#print axioms oddUnequalImpossible
#print axioms oddStrictColors
#print axioms evenUnequalImpossible
#print axioms evenStrictColors
#print axioms productLower
#print axioms localStrictDefect
#print axioms evenSecondBudgetContradiction
#print axioms defectCharge
end RankTwo71
