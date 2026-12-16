import Std

namespace Agent50Cubic

def vb : Nat → Nat
  | 0 => 6
  | h+1 => vb h + (h+4)

def eb : Nat → Nat
  | 0 => 9
  | h+1 => eb h + (vb (h+1) - 1)

theorem vb_pos (h : Nat) : 1 ≤ vb h := by
  cases h <;> simp [vb] <;> omega

theorem vb_formula (h : Nat) : 2 * vb h = (h+3)*(h+4) := by
  induction h with
  | zero => decide
  | succ h ih =>
    simp only [vb]
    simp only [Nat.mul_add, Nat.add_mul] at ih ⊢
    omega

theorem eb_formula (h : Nat) :
    6 * eb h + 6*(h+3) = (h+3)*(h+4)*(h+5)+12 := by
  induction h with
  | zero => decide
  | succ h ih =>
    have hv := vb_formula (h+1)
    have hp := vb_pos (h+1)
    simp only [eb]
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_one, Nat.one_mul] at ih hv ⊢
    omega

-- A descent chain of exact-cap projected graphs, indexed by cap minus three.
-- v counts projected vertices and e counts midpoint edges, with multiplicity.
-- These are necessary combinatorial inequalities, not a formalization of BFS.
theorem chain_bounds (v e : Nat → Nat) (hv0 : 6 ≤ v 0) (he0 : 9 ≤ e 0)
    (hv : ∀ h, v h + (h+4) ≤ v (h+1))
    (he : ∀ h, e h + v (h+1) ≤ e (h+1) + 1) (h : Nat) :
    vb h ≤ v h ∧ eb h ≤ e h := by
  induction h with
  | zero => exact ⟨hv0, he0⟩
  | succ h ih =>
    have hv' := hv h
    have he' := he h
    have hp := vb_pos (h+1)
    constructor
    · simp only [vb]
      omega
    · simp only [eb]
      have hs : vb (h+1) ≤ v (h+1) := by
        simp only [vb]
        omega
      omega

theorem order_bound (v e : Nat → Nat) (hv0 : 6 ≤ v 0) (he0 : 9 ≤ e 0)
    (hv : ∀ h, v h + (h+4) ≤ v (h+1))
    (he : ∀ h, e h + v (h+1) ≤ e (h+1) + 1)
    (h n : Nat) (hn : v h + e h ≤ n) :
    (h+3)*(h+4)*(h+8)+12 ≤ 6*n + 6*(h+3) := by
  have ⟨hvb, heb⟩ := chain_bounds v e hv0 he0 hv he h
  have h1 := vb_formula h
  have h2 := eb_formula h
  simp only [Nat.mul_add, Nat.add_mul] at h1 h2 ⊢
  omega

#print axioms vb_formula
#print axioms eb_formula
#print axioms chain_bounds
#print axioms order_bound
end Agent50Cubic
