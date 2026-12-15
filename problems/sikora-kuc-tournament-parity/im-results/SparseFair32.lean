import Std
namespace SparseFair32
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n
theorem tri_add_four (n : Nat) : tri (n+4) = tri n + 4*n + 6 := by
  simp [tri]
  omega
theorem tri_mod_four (j r : Nat) : tri (4*j+r) % 2 = tri r % 2 := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [show 4*(j+1)+r = (4*j+r)+4 by omega, tri_add_four]
    omega
theorem tri_reduce (n : Nat) : tri n % 2 = tri (n%4) % 2 := by
  have h := tri_mod_four (n/4) (n%4)
  have he : 4*(n/4)+n%4=n := by omega
  rw [he] at h
  exact h
theorem occupancy_residue (n c : Nat) (hc : c ≤ 1) :
    (c*n)%2 = tri n%2 ↔
    n%4 = 0 ∨ (n%4 = 1 ∧ c = 0) ∨ (n%4 = 3 ∧ c = 1) := by
  rw [tri_reduce]
  have hr : n%4 < 4 := Nat.mod_lt _ (by decide)
  have hrCases : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
  have hcCases : c=0 ∨ c=1 := by omega
  rcases hcCases with hc0 | hc1 <;> subst c
  all_goals rcases hrCases with h | h | h | h <;> rw [h] <;> simp [tri] <;> omega
theorem no_double (c : Nat) (hc : c ≤ 1) : (c*2)%2 ≠ tri 2%2 := by
  intro h
  have h' := (occupancy_residue 2 c hc).mp h
  omega
theorem base_count (k c : Nat) (hc : c ≤ 1) (h : (c*k)%2=tri k%2) :
    ∃ j : Nat, k=4*j ∨ (c=0 ∧ k=4*j+1) ∨ (c=1 ∧ k=4*j+3) := by
  refine ⟨k/4, ?_⟩
  have h' := (occupancy_residue k c hc).mp h
  omega
theorem quotient_increment (k r : Nat) (_hr : r < 4) (h : k%4=r) :
    k=r+4*(k/4) := by omega
#print axioms tri_add_four
#print axioms tri_mod_four
#print axioms tri_reduce
#print axioms occupancy_residue
#print axioms no_double
#print axioms base_count
#print axioms quotient_increment
end SparseFair32
