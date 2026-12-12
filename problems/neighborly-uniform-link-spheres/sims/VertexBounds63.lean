import Lean

-- Numerator identity after clearing the positive binomial ratio denominators.
theorem odd_identity (k m : Int) :
 (m-k)*(m-1)*(m+2*k+2)*(k+3)*(m+k-1) -
 2*((m+k)*(m+k+1)*(m+k+2)*(m+k-1)-k*(k+1)*(k+2)*(k+3)) =
 (k+1)*(m+k)*(m-1)*(m-k-5)*(m+2*k+2) := by
  grind

theorem even_identity (k m : Int) :
 (m-k-1)*(m-1)*(k+3)*(m+k) -
 2*((m+k+1)*(m+k+2)*(m+k)-(k+1)*(k+2)*(k+3)) =
 (m-1)*(m+k+1)*((k+1)*m-k*k-9*k-12) := by
  grind

theorem odd_bound (k m D E : Int) (hk : 1 <= k) (hm : 2 <= m)
 (hD : 0 < D) (hE : 0 < E)
 (heq : D*(k+3)*(m+k-1) = E*(k+1)*(m+k)*(m-k-5)) : 3*k+8 <= m+2*k+2 := by
  have p1 : 0 < k+3 := by omega
  have p2 : 0 < m+k-1 := by omega
  have hp : 0 < D*(k+3)*(m+k-1) := Int.mul_pos (Int.mul_pos hD p1) p2
  by_cases h : 0 < m-k-5
  · omega
  · have h0 : m-k-5 <= 0 := by omega
    have a : 0 < E*(k+1)*(m+k) := Int.mul_pos (Int.mul_pos hE (by omega)) (by omega)
    have b := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt a) h0
    omega

theorem even_scalar (k m D E : Int) (hk : 1 <= k) (hm : 2 <= m)
 (hD : 0 < D) (hE : 0 < E)
 (heq : D*(k+3)*(m+k) = E*(m+k+1)*((k+1)*m-k*k-9*k-12)) :
  k*k+9*k+12 < (k+1)*m := by
  have hp : 0 < D*(k+3)*(m+k) := Int.mul_pos (Int.mul_pos hD (by omega)) (by omega)
  by_cases h : 0 < (k+1)*m-k*k-9*k-12
  · omega
  · have h0 : (k+1)*m-k*k-9*k-12 <= 0 := by omega
    have a : 0 < E*(m+k+1) := Int.mul_pos hE (by omega)
    have b := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt a) h0
    omega

theorem even_bound_large (k m : Int) (hk : 1 <= k)
 (h : k*k+9*k+12 < (k+1)*m) : k+9 <= m := by
  by_cases h0 : k+9 <= m
  · exact h0
  · have h1 : m <= k+8 := by omega
    have hh := Int.mul_le_mul_of_nonneg_left h1 (show 0 <= k+1 by omega)
    have he : (k+1)*(k+8) = k*k+9*k+8 := by grind
    omega

theorem even_bound_small (k m : Int) (hk : 1 <= k) (hk' : k <= 3)
 (h : k*k+9*k+12 < (k+1)*m) :
 (k=1 -> 12<=m) ∧ (k=2 -> 12<=m) ∧ (k=3 -> 13<=m) := by
  constructor
  · intro h1; subst k; omega
  · constructor
    · intro h1; subst k; omega
    · intro h1; subst k; omega

#print axioms odd_identity
#print axioms even_identity
#print axioms odd_bound
#print axioms even_scalar
#print axioms even_bound_large
#print axioms even_bound_small
