import Std

namespace DenseGapFour93

-- Exact gap-four polynomial after multiplying by 12.
def Q4 (n h M N : Int) : Int :=
    4*n*(n+1)*N+3*(n+1)^2*M^2-12*n*(n+1)^2*M*h-
    9*n^2*(n+1)^2*h+6*n^2*(n+1)^2*h^2

theorem Q4_factor (n h M N : Int) :
    Q4 n h M N = 4*n*(n+1)*N +
      3*(n+1)^2*(M^2-4*M*(n*h)-3*n*(n*h)+2*(n*h)^2) := by
  unfold Q4
  grind

theorem Q4_even_first_odd (a b h N : Int) :
    Q4 (2*a) h (2*b+1) N % 2 = 1 := by
  unfold Q4
  have hh : 4*(2*a)*(2*a+1)*N+3*(2*a+1)^2*(2*b+1)^2-
    12*(2*a)*(2*a+1)^2*(2*b+1)*h-
    9*(2*a)^2*(2*a+1)^2*h+6*(2*a)^2*(2*a+1)^2*h^2 =
    1+2*(4*a*(2*a+1)*N +
      (3*(2*a+1)^2*(2*b+1)^2-1)/2 -
      6*(2*a)*(2*a+1)^2*(2*b+1)*h-
      18*a^2*(2*a+1)^2*h+3*(2*a)^2*(2*a+1)^2*h^2) := by
    have H : 3*(2*a+1)^2*(2*b+1)^2 =
      1+2*(1+6*(a+a^2)+6*(b+b^2)+24*(a+a^2)*(b+b^2)) := by grind
    rw [H]
    have Hd : (1+2*(1+6*(a+a^2)+6*(b+b^2)+24*(a+a^2)*(b+b^2))-1)/2 =
      1+6*(a+a^2)+6*(b+b^2)+24*(a+a^2)*(b+b^2) := by omega
    rw [Hd]
    grind
  rw [hh]
  omega

theorem twin_residue_p : Q4 2 0 7 115 = 4083 := by decide

theorem twin_residue_q (N : Int) : Q4 0 0 1 N = 3 := by
  simp [Q4]

theorem small_mixed_cases :
  6 * (4 : Nat)^2 * 5^2 >= 4 * 2^6 ∧
  10 * (8 : Nat)^2 * 9^2 >= 4 * 2^10 ∧
  18 * (16 : Nat)^2 * 17^2 >= 4 * 2^18 ∧
  5 * (3 : Nat)^2 * 4^2 >= 4 * 2^5 ∧
  9 * (7 : Nat)^2 * 8^2 >= 4 * 2^9 ∧
  9 * (7 : Nat)^2 * 9^2 >= 4 * 2^9 := by decide

end DenseGapFour93

#print axioms DenseGapFour93.Q4_factor
#print axioms DenseGapFour93.Q4_even_first_odd
#print axioms DenseGapFour93.twin_residue_p
#print axioms DenseGapFour93.twin_residue_q
#print axioms DenseGapFour93.small_mixed_cases
