import Std

namespace Erosion142

def mass (L : Nat) : Nat → Nat
  | 0 => 0
  | q+1 => mass L q + (L-q)

theorem mass_shift (L q : Nat) : mass (L+1) (q+1) = L+1 + mass L q := by
  induction q with
  | zero => simp [mass]
  | succ q ih =>
    change mass (L+1) (q+1) + (L+1-(q+1)) = L+1 + (mass L q + (L-q))
    rw [ih]
    omega

theorem mass_diag (L : Nat) : 2 * mass L L = L*(L+1) := by
  induction L with
  | zero => simp [mass]
  | succ L ih =>
    rw [mass_shift, Nat.mul_add, ih]
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega

theorem mass_stable (L q : Nat) (h : L ≤ q) : mass L q = mass L L := by
  induction q with
  | zero =>
    have he : L = 0 := by omega
    subst L
    rfl
  | succ q ih =>
    by_cases hq : L ≤ q
    · simp [mass, ih hq, Nat.sub_eq_zero_of_le hq]
    · have he : L = q+1 := by omega
      simp [he]

theorem triangular (L q : Nat) (h : L ≤ q) : 2 * mass L q = L*(L+1) := by
  rw [mass_stable L q h, mass_diag]

theorem gap_mass_bound (ls : List Nat) (q M : Nat)
    (h : ∀ L ∈ ls, L ≤ q ∧ L ≤ M) :
    2 * (ls.map (fun L => mass L q)).sum ≤ ls.sum * (M+1) := by
  induction ls with
  | nil => simp
  | cons L ls ih =>
    have hL := h L (by simp)
    have htail : ∀ K ∈ ls, K ≤ q ∧ K ≤ M := by
      intro K hk
      exact h K (by simp [hk])
    have ht := ih htail
    have hb : L*(L+1) ≤ L*(M+1) := Nat.mul_le_mul_left L (by omega)
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.mul_add, triangular L q hL.1, Nat.add_mul]
    exact Nat.add_le_add hb ht

#print axioms triangular
#print axioms gap_mass_bound
end Erosion142
