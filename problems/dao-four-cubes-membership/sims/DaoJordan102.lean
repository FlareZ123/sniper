import Std
namespace DaoJordan102

theorem block_bound (j L : Nat)
    (h : ∀ k : Nat, j + 2*k < L → 3*k ≤ j + 2*k) : L ≤ 3*j+2 := by
  by_cases hn : L ≤ 3*j+2
  · exact hn
  · have hlt : j+2*(j+1)<L := by omega
    have hc := h (j+1) hlt
    omega

theorem nonzero_case (j q c L : Nat) (hq : 2*c ≤ q+2)
    (hL : L ≤ 3*j+2) (hNZ : j+q < L) : c ≤ j+1 := by
  omega

theorem exceptional_case (j q c L : Nat) (hq : 2*c ≤ q+2)
    (hL : L ≤ 3*j+2) (hNZ : j+q < L) (hc : c=j+1) :
    (q=2*j ∧ (L=3*j+1 ∨ L=3*j+2)) ∨
    (q=2*j+1 ∧ L=3*j+2) := by
  omega

theorem regular_exponents (j q c : Nat) (hj : c≤j) :
    (q+c)+(j-c)=q+j := by omega

theorem exceptional_exponents (j q c : Nat) (hc : c=j+1) :
    j+q+1=q+c := by omega

theorem coefficient_cancellation (n : Int) :
    2*n + (-2*n) = 0 := by omega

theorem residual_coefficient (n : Int) :
    2*n*n - n*(n-1) = n*(n+1) := by
  grind

theorem residual_nonzero (n : Int) (hn : 0<n) :
    n*(n+1) > 0 := by
  have hn' : 0<n+1 := by omega
  exact Int.mul_pos hn hn'

theorem no_double_coordinate (a b rest : Nat) :
    ¬ (3*a > 2*(a+b+rest) ∧ 3*b > 2*(a+b+rest)) := by omega

#print axioms block_bound
#print axioms nonzero_case
#print axioms exceptional_case
#print axioms regular_exponents
#print axioms exceptional_exponents
#print axioms coefficient_cancellation
#print axioms residual_coefficient
#print axioms residual_nonzero
#print axioms no_double_coordinate

end DaoJordan102
