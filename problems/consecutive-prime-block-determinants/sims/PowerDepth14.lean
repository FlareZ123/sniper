import Std

/-
Arithmetic core of the exact 2-primary power-depth lemma.
The finite-field step uses cyclicity of (Z/ell Z)^× and is stated
separately in the accompanying research note.
-/

theorem odd_order_depth_divides (e m s : Nat) :
    2^(s+1) * e ∣ 2 * e * (2^s * m) := by
  refine ⟨m, ?_⟩
  simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem even_order_depth_divides (e m s : Nat) :
    2^s * (2 * e) ∣ 2 * e * (2^s * m) := by
  refine ⟨m, ?_⟩
  simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem odd_order_next_depth_not_divides (e m s : Nat)
    (he : 0 < e) (hm : m % 2 = 1) :
    ¬ (2^(s+2) * e) ∣ 2 * e * (2^s * m) := by
  intro h
  rcases h with ⟨n, hn⟩
  have hEq : e * (2^(s+2) * n) = e * (2 * (2^s * m)) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hn.symm
  have hcancel := Nat.mul_left_cancel he hEq
  have hpowEq : 2^(s+2) = 2^s * 4 := by
    simp [Nat.pow_add, Nat.pow_two]
  have hpow : 2^s * (4 * n) = 2^s * (2 * m) := by
    simpa [hpowEq, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hcancel
  have hfour : 4 * n = 2 * m :=
    Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < (2 : Nat))) hpow
  omega

theorem even_order_next_depth_not_divides (e m s : Nat)
    (he : 0 < e) (hm : m % 2 = 1) :
    ¬ (2^(s+1) * (2 * e)) ∣ 2 * e * (2^s * m) := by
  intro h
  rcases h with ⟨n, hn⟩
  have hEq : (2 * e) * (2^(s+1) * n) = (2 * e) * (2^s * m) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hn.symm
  have hcancel := Nat.mul_left_cancel (Nat.mul_pos (by decide : 0 < (2 : Nat)) he) hEq
  have hpowEq : 2^(s+1) = 2^s * 2 := by
    simp [Nat.pow_succ]
  have hpow : 2^s * (2 * n) = 2^s * m := by
    simpa [hpowEq, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hcancel
  have htwo : 2 * n = m :=
    Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < (2 : Nat))) hpow
  omega
