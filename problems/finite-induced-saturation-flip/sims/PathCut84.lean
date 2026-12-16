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

// The path-cut strong ordering and the finite pigeonhole step used in the
// induced-K_(2,3) infinite-Hamming-dimension argument are checked below.
def pathAdj (r a j : Nat) : Prop :=
  if a < r then j < 2 * (a + 1) else 2 * (a - r) + 1 ≤ j

theorem path_strong_order (r a b j k : Nat)
    (hab : a < b) (hjk : j < k)
    (h1 : pathAdj r a k) (h2 : pathAdj r b j) :
    pathAdj r a j ∧ pathAdj r b k := by
  by_cases hae : a < r
  · by_cases hbe : b < r
    · simp [pathAdj, hae] at h1
      simp [pathAdj, hae, hbe] at h2 ⊢
      omega
    · simp [pathAdj, hae] at h1
      simp [pathAdj, hbe] at h2
      simp [pathAdj, hae, hbe]
      omega
  · by_cases hbe : b < r
    · omega
    · simp [pathAdj, hae] at h1
      simp [pathAdj, hbe] at h2
      simp [pathAdj, hae, hbe]
      omega

theorem no_injective_fin_three_to_two (f : Fin 3 → Fin 2) :
    ¬ Function.Injective f := by
  intro hf
  have h01 : (f 0).val ≠ (f 1).val := by
    intro h
    exact (by decide : (0 : Fin 3) ≠ 1) (hf (Fin.ext h))
  have h02 : (f 0).val ≠ (f 2).val := by
    intro h
    exact (by decide : (0 : Fin 3) ≠ 2) (hf (Fin.ext h))
  have h12 : (f 1).val ≠ (f 2).val := by
    intro h
    exact (by decide : (1 : Fin 3) ≠ 2) (hf (Fin.ext h))
  have h0 := (f 0).isLt
  have h1 := (f 1).isLt
  have h2 := (f 2).isLt
  omega
