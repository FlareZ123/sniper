import Std

/-! Exact finite two-star scalar comparison. The graph path counting,
macroscopic rigidity and limiting estimates are external. -/
namespace DoubleStar46

def cap (K a Q1 Q2 Q3 : Int) : Int :=
  (K-a)*Q1+a*(a+1)*((K-a-2)*(Q2-Q3)+Q2)

def J (M K a : Int) := 2*(a+1)*K-M-(a+1)*(3*a+4)

theorem pair_T_identity (M B Q1 Q2 Q3 : Int)
    (hB : B=M*Q1) (h1 : Q1=1+(M-1)*Q2) (h2 : Q2=1+(M-2)*Q3) :
    (M-3)*B+2*M = M*(M-1)*(M-2)*(Q2-Q3) := by grind

theorem pair_U_identity (M B Q1 Q2 : Int)
    (hB : B=M*Q1) (h1 : Q1=1+(M-1)*Q2) :
    B-M=M*(M-1)*Q2 := by grind

theorem placement_slope (M B : Int) :
    (M-2)*(B-M)-2*((M-3)*B+2*M) = (4-M)*B-M*(M+2) := by grind

theorem placement_strict (M B : Int) (hM : 4 ≤ M) (hB : 0 ≤ B) :
    (M-2)*(B-M)-2*((M-3)*B+2*M)<0 := by
  rw [placement_slope]
  have h1 := Int.mul_nonneg (show 0 ≤ M-4 by omega) hB
  have h2 := Int.mul_pos (show 0 < M by omega) (show 0 < M+2 by omega)
  grind

theorem adjacent_raw (K a Q1 Q2 Q3 : Int) :
    cap K (a+1) Q1 Q2 Q3-cap K a Q1 Q2 Q3 =
      -Q1+(a+1)*((2*K-3*a-6)*(Q2-Q3)+2*Q2) := by
  simp [cap]; grind

theorem adjacent_exact (M K a Q1 Q2 Q3 : Int)
    (h1 : Q1=1+(M-1)*Q2) (h2 : Q2=1+(M-2)*Q3) :
    cap K (a+1) Q1 Q2 Q3-cap K a Q1 Q2 Q3 = J M K a*(Q2-Q3)+2*a*Q3 := by
  rw [adjacent_raw]
  simp [J]
  grind

theorem adjacent_increasing (M K a Q1 Q2 Q3 : Int)
    (h1 : Q1=1+(M-1)*Q2) (h2 : Q2=1+(M-2)*Q3)
    (ha : 1 ≤ a) (hQ : 0 < Q3) (hM : 2*a < M-3) (hJ : 0 ≤ J M K a) :
    cap K a Q1 Q2 Q3 < cap K (a+1) Q1 Q2 Q3 := by
  have hd : 0 < Q2-Q3 := by
    have hp := Int.mul_nonneg (show 0 ≤ M-3 by omega) (show 0 ≤ Q3 by omega)
    grind
  have hp := Int.mul_nonneg hJ (show 0 ≤ Q2-Q3 by omega)
  have ht := Int.mul_pos (show 0 < 2*a by omega) hQ
  have he := adjacent_exact M K a Q1 Q2 Q3 h1 h2
  omega

theorem adjacent_decreasing (M K a Q1 Q2 Q3 : Int)
    (h1 : Q1=1+(M-1)*Q2) (h2 : Q2=1+(M-2)*Q3)
    (_ha : 1 ≤ a) (hQ : 0 < Q3) (hM : 2*a < M-3) (hJ : J M K a < 0) :
    cap K (a+1) Q1 Q2 Q3 < cap K a Q1 Q2 Q3 := by
  have hd : 2*a*Q3 < Q2-Q3 := by
    have hp := Int.mul_pos (show 0 < M-3-2*a by omega) hQ
    grind
  have hpos : 0 ≤ Q2-Q3 := by
    have hp := Int.mul_nonneg (show 0 ≤ M-3 by omega) (show 0 ≤ Q3 by omega)
    grind
  have hb := Int.mul_le_mul_of_nonneg_right (show J M K a ≤ -1 by omega) hpos
  have he := adjacent_exact M K a Q1 Q2 Q3 h1 h2
  omega

theorem J_step (M K a : Int) : J M K (a+1)-J M K a=2*K-6*a-10 := by
  simp [J]; grind

theorem J_quadratic (M K a : Int) : J M K a=(a+1)*(2*K-3*(a+1)-1)-M := by
  simp [J]; grind

-- Scale the leading first-order coefficient A(a,u) by denominator q.
def lead (a p q : Int) := -a*q+a*(a+1)*p

theorem lead_step (a p q : Int) : lead (a+1) p q-lead a p q=2*(a+1)*p-q := by
  simp [lead]; grind

#print axioms pair_T_identity
#print axioms pair_U_identity
#print axioms placement_slope
#print axioms placement_strict
#print axioms adjacent_raw
#print axioms adjacent_exact
#print axioms adjacent_increasing
#print axioms adjacent_decreasing
#print axioms J_step
#print axioms J_quadratic
#print axioms lead_step
end DoubleStar46
