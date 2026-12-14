import Lean

def tri : Nat → Nat
  | 0 => 0
  | n + 1 => tri n + (n + 1)

theorem tri_step (n : Nat) :
    n * (n + 1) + 2 * (n + 1) = (n + 1) * (n + 2) := by
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.add_assoc, Nat.add_comm]

theorem twice_tri (n : Nat) : 2 * tri n = n * (n + 1) := by
  induction n with
  | zero => simp [tri]
  | succ n ih =>
      change 2 * (tri n + (n + 1)) = (n + 1) * (n + 2)
      rw [Nat.mul_add, ih]
      exact tri_step n

theorem path_cut_edge_count (r : Nat) :
    4 * tri r = 2 * (r * r + r) := by
  have h := twice_tri r
  rw [show r + 1 = Nat.succ r by rfl, Nat.mul_succ] at h
  omega

theorem path_cut_nonoverlap_count (r : Nat) :
    4 * tri r - 2 * r = 2 * (r * r) := by
  have h := path_cut_edge_count r
  omega
