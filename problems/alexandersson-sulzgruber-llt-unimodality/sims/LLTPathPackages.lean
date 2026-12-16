import Std

namespace LLTPathPackages

/-- The two possibilities for choosing packages of total weight six. -/
theorem package_cases (a b : Nat) (h : a + 6*b = 6) :
    (a = 6 ∧ b = 0) ∨ (a = 0 ∧ b = 1) := by omega

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def coeff (j : Nat) : Nat :=
  2 * (choose 10 1 * choose 1 j + choose 6 6 * choose 6 j)

theorem coeff_values : (List.range 7).map coeff = [22, 32, 30, 40, 30, 12, 2] := by decide

theorem not_unimodal : ¬ ∃ m : Nat,
    (∀ i : Nat, i < m → coeff i ≤ coeff (i+1)) ∧
    (∀ i : Nat, m ≤ i → coeff (i+1) ≤ coeff i) := by
  intro ⟨m, inc, dec⟩
  by_cases h : 1 < m
  · have hh := inc 1 h
    change coeff 1 ≤ coeff 2 at hh
    have hv : coeff 1 = 32 ∧ coeff 2 = 30 := by decide
    omega
  · have hh := dec 2 (by omega)
    change coeff 3 ≤ coeff 2 at hh
    have hv : coeff 2 = 30 ∧ coeff 3 = 40 := by decide
    omega

theorem valley : coeff 1 > coeff 2 ∧ coeff 3 > coeff 2 := by decide

#print axioms package_cases
#print axioms coeff_values
#print axioms not_unimodal
#print axioms valley
end LLTPathPackages
