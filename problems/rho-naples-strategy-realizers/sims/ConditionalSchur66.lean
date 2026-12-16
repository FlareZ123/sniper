import Std
namespace ConditionalSchur66

-- The grounded H-block Schur complement, multiplied by B=O+H mass.
-- d represents sum p_i*x_i^2 and t represents sum p_i*x_i.
def schurForm (P B W d t : Int) : Int := P*B*d-W*t*t

theorem schur_increment_identity (P B W delta d t : Int) :
    schurForm P B (W-delta) d t - schurForm P B W d t = delta*t*t := by
  unfold schurForm
  simp only [Int.sub_mul]
  omega

theorem schur_increases (P B W delta d t : Int) (hd : 0 <= delta) :
    schurForm P B W d t <= schurForm P B (W-delta) d t := by
  have hs : 0 <= t*t := by
    by_cases h : 0 <= t
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h : 0 <= delta*(t*t) := Int.mul_nonneg hd hs
  have he := schur_increment_identity P B W delta d t
  rw [Int.mul_assoc] at he
  omega

-- Effective coefficient after eliminating the E block: 1+E/B=W/B.
theorem coefficient_identity (B E : Nat) : B+E = 1*B+E := by simp

-- Cross multiplication for the H=1 top-state probability QM/(QN+A).
theorem one_ineligible_top_step (Q M A N : Nat) :
    Q*M*(Q*N+A) <= Q*(M+1)*(Q*N+(A+1)) := by
  exact Nat.mul_le_mul (Nat.mul_le_mul_left Q (by omega)) (by omega)

theorem one_ineligible_top_strict (Q M A N : Nat) (hq : 0 < Q) (hN : 0 < N) :
    Q*M*(Q*N+A) < Q*(M+1)*(Q*N+(A+1)) := by
  have h : 0 < Q*N+A := by have := Nat.mul_pos hq hN; omega
  calc
    Q*M*(Q*N+A) < Q*(M+1)*(Q*N+A) :=
      Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_left (by omega) hq) h
    _ <= Q*(M+1)*(Q*N+(A+1)) := Nat.mul_le_mul_left _ (by omega)

-- Two-color upper-set cost dynamic programming uses the following local inequality.
theorem add_min_bound (x y c : Int) : min x y + c <= x+c ∧ min x y+c <= y+c := by
  exact ⟨Int.add_le_add_right (Int.min_le_left x y) c, Int.add_le_add_right (Int.min_le_right x y) c⟩

#print axioms schur_increment_identity
#print axioms schur_increases
#print axioms coefficient_identity
#print axioms one_ineligible_top_step
#print axioms one_ineligible_top_strict
#print axioms add_min_bound
end ConditionalSchur66
