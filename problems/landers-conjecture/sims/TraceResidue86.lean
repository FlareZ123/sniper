import Std

/- The scalar feasibility reduction in the quotient trace-residue theorem.
   When K < N, the smallest P >= N with P = K (mod 2) is N or N+1.
   Replacing a feasible P by this value preserves all scalar inequalities. -/
namespace TraceResidue86

theorem reduce_candidate (A Q B N P K M : Nat)
    (hN : N <= P)
    (hpar : P % 2 = K % 2)
    (hKN : K <= N)
    (hMK : P <= M * K)
    (hBudget : A * P - Q * K <= B) :
    Exists fun P' => (P' = N ∨ P' = N + 1) ∧ K <= P' ∧
      P' <= M * K ∧ P' % 2 = K % 2 ∧ A * P' - Q * K <= B := by
  by_cases h : N % 2 = K % 2
  · refine ⟨N, Or.inl rfl, ?_, ?_, ?_, ?_⟩
    · omega
    · omega
    · omega
    · have hmul : A * N <= A * P := Nat.mul_le_mul_left A hN
      exact Nat.le_trans (Nat.sub_le_sub_right hmul (Q * K)) hBudget
  · refine ⟨N + 1, Or.inr rfl, ?_, ?_, ?_, ?_⟩
    · omega
    · omega
    · omega
    · have hNP : N + 1 <= P := by omega
      have hmul : A * (N + 1) <= A * P := Nat.mul_le_mul_left A hNP
      exact Nat.le_trans (Nat.sub_le_sub_right hmul (Q * K)) hBudget

end TraceResidue86
