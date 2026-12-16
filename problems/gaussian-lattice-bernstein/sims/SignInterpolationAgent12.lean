import Std

namespace Agent12

/-- Root multiplicity budget: simple roots at sign changes of the continuous
part, double roots at atoms, and at least one minimum-width atom. -/
theorem sign_polynomial_degree (n b z : Nat) (hb : b < n)
    (hz : z ≤ 2*(n-b)-2) : z+2*b ≤ 2*n-2 := by omega

/-- The expanded exponents of (1+u)^k, retaining multiplicity. -/
def pascalExponents : Nat → List Nat
  | 0 => [0]
  | k+1 => pascalExponents k ++ (pascalExponents k).map Nat.succ

theorem pascal_length (k : Nat) : (pascalExponents k).length = 2^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp [pascalExponents, ih, Nat.pow_succ]
    omega

theorem pascal_support (k j : Nat) (hj : j ∈ pascalExponents k) : j ≤ k := by
  induction k generalizing j with
  | zero => simpa [pascalExponents] using hj
  | succ k ih =>
    simp only [pascalExponents, List.mem_append, List.mem_map] at hj
    rcases hj with hj | ⟨i, hi, rfl⟩
    · have h := ih j hj
      omega
    · have h := ih i hi
      omega

/-- Evaluation of the repeated-exponent expansion over rational numbers. -/
theorem sum_succ_power (u : Rat) (l : List Nat) :
    ((l.map fun j => u ^ (j+1)).sum) = u * ((l.map fun j => u^j).sum) := by
  induction l with
  | nil => simp
  | cons j l ih =>
    simp only [List.map_cons, List.sum_cons, ih, Rat.mul_add]
    rw [Rat.pow_succ, Rat.mul_comm (u^j) u]

theorem pascal_eval (u : Rat) (k : Nat) :
    ((pascalExponents k).map (fun j => u^j)).sum = (1+u)^k := by
  induction k with
  | zero => simp [pascalExponents, Rat.add_zero]
  | succ k ih =>
    simp only [pascalExponents, List.map_append, List.sum_append, List.map_map]
    change ((pascalExponents k).map (fun j => u^j)).sum +
      ((pascalExponents k).map (fun j => u^(j+1))).sum = (1+u)^(k+1)
    rw [sum_succ_power, ih, Rat.pow_succ, Rat.mul_add, Rat.mul_one]
    rw [Rat.mul_comm ((1+u)^k) u]

/-- All sample indices arising from u^(l-M)(1+u)^(2M-l) are
in [-M,M], exactly the claimed real sample window. -/
theorem logistic_sample_window (M l j : Nat) (hl : l ≤ 2*M)
    (hj : j ∈ pascalExponents (2*M-l)) :
    -(M : Int) ≤ (l : Int)-(M : Int)+(j : Int) ∧
      (l : Int)-(M : Int)+(j : Int) ≤ (M : Int) := by
  have h := pascal_support (2*M-l) j hj
  omega

/-- A finite real sample count 2M+1 with M=2n. -/
theorem sample_count (n : Nat) : 2*(2*n)+1 = 4*n+1 := by omega

#print axioms sign_polynomial_degree
#print axioms pascal_length
#print axioms pascal_support
#print axioms pascal_eval
#print axioms logistic_sample_window
#print axioms sample_count
end Agent12
