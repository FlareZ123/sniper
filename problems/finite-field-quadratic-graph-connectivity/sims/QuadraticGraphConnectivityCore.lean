import Std

namespace QuadraticGraphConnectivityCore

/-- The cut-indicator Rayleigh vector has squared norm N*m*(N-m)
    after multiplying by N. -/
theorem centered_indicator_norm_identity (N m : Nat) (h : m ≤ N) :
    m * (N - m) * (N - m) + m * m * (N - m) = N * m * (N - m) := by
  calc
    m * (N - m) * (N - m) + m * m * (N - m)
        = (m + (N - m)) * m * (N - m) := by
          rw [Nat.add_mul, Nat.add_mul]
          simp [Nat.add_comm, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = N * m * (N - m) := by
          rw [Nat.add_sub_of_le h]

/-- If every vertex in each side of a cut has degree at least delta,
    then the cut-indicator Rayleigh quotient is at least delta. -/
theorem component_rayleigh_lower
    (N m delta inside outside : Nat)
    (hcut : m ≤ N)
    (hinside : delta * m ≤ inside)
    (houtside : delta * (N - m) ≤ outside) :
    delta * (N * m * (N - m)) ≤
      (N - m) * (N - m) * inside + m * m * outside := by
  have h1 := Nat.mul_le_mul_left ((N - m) * (N - m)) hinside
  have h2 := Nat.mul_le_mul_left (m * m) houtside
  have hsum := Nat.add_le_add h1 h2
  have hid := centered_indicator_norm_identity N m hcut
  have hterm1 : (N - m) * (N - m) * (delta * m) =
      delta * (m * (N - m) * (N - m)) := by
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have hterm2 : m * m * (delta * (N - m)) =
      delta * (m * m * (N - m)) := by
    simp [Nat.mul_assoc, Nat.mul_left_comm]
  have hid2 : (N - m) * (N - m) * (delta * m) +
      m * m * (delta * (N - m)) = delta * (N * m * (N - m)) := by
    rw [hterm1, hterm2, ← Nat.mul_add, ← hid]
  calc
    delta * (N * m * (N - m))
        = (N - m) * (N - m) * (delta * m) +
            m * m * (delta * (N - m)) := by
          symm
          exact hid2
    _ ≤ (N - m) * (N - m) * inside + m * m * outside := hsum

/-- A spectral upper bound on the centered cut vector forces the minimum
    degree lower bound to be no larger than that spectral bound. -/
theorem spectral_cut_obstruction
    (N m delta L inside outside : Nat)
    (hm0 : 0 < m)
    (hmN : m < N)
    (hinside : delta * m ≤ inside)
    (houtside : delta * (N - m) ≤ outside)
    (hspectral : (N - m) * (N - m) * inside + m * m * outside ≤
      L * (N * m * (N - m))) :
    delta ≤ L := by
  have hcut : m ≤ N := Nat.le_of_lt hmN
  have hRayleigh := component_rayleigh_lower N m delta inside outside
    hcut hinside houtside
  have hW : 0 < N * m * (N - m) :=
    Nat.mul_pos (Nat.mul_pos (Nat.lt_trans hm0 hmN) hm0)
      (Nat.sub_pos_of_lt hmN)
  exact Nat.le_of_mul_le_mul_right (Nat.le_trans hRayleigh hspectral) hW

end QuadraticGraphConnectivityCore
