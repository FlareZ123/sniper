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

-- The two Hudson-Williams Case (iv) branches reduce the 32nd-power
-- coefficient C = b/4 + d - 2(u+w) to a single parity bit.

theorem hudson_williams_caseA_coeff (B D U W : Int) :
    (32 * B) / 4 + 8 * D - 2 * (4 * U + 4 * W) =
      8 * (B + D - U - W) := by
  omega

theorem hudson_williams_caseB_coeff (Y Z U W : Int)
    (hY : Y % 2 = 1) (hZ : Z % 2 = 1) :
    (16 * Y) / 4 + 4 * Z - 2 * ((4 * U + 2) + (4 * W + 2)) =
      8 * ((Y + Z) / 2 - U - W - 1) := by
  omega


namespace CofactorMatrixAgent14

/-- The first cofactor determinant gives the positive-odd quotient parameterization. -/
theorem parameterization
    (e r U V W t m : Int)
    (he : e >= 3)
    (hU : U = 1 + e * r)
    (hdet : U * V - e * W = t)
    (hV : V = e * m + t) :
    W = U * m + t * r := by
  have hmul : e * W = e * (U * m + t * r) := by
    calc
      e * W = U * V - t := by omega
      _ = U * (e * m + t) - t := by rw [hV]
      _ = e * (U * m + t * r) := by
        rw [hU]
        simp [mul_add, add_mul, mul_assoc, mul_comm, mul_left_comm]
  have hz : e * (W - (U * m + t * r)) = 0 := by omega
  have hne : e ≠ 0 := by omega
  rcases mul_eq_zero.mp hz with h | h
  · omega
  · omega


/-- The first cofactor determinant always has this integer parameterization. -/
theorem exists_parameterization
    (e r U V W t : Int)
    (he : e >= 3)
    (hU : U = 1 + e * r)
    (hdet : U * V - e * W = t) :
    ∃ m : Int, V = e * m + t ∧ W = U * m + t * r := by
  refine ⟨W - r * V, ?_, ?_⟩
  · have hdet' : (1 + e * r) * V - e * W = t := by simpa [hU] using hdet
    have hrel : V - t = e * (W - r * V) := by
      calc
        V - t = V - ((1 + e * r) * V - e * W) := by rw [hdet']
        _ = e * (W - r * V) := by
          simp [mul_add, add_mul, mul_assoc, mul_comm, mul_left_comm]
    omega
  · exact parameterization e r U V W t (W - r * V) he hU hdet (by omega)


/-- Odd e and the positive-even cofactor force the quotient parameter positive odd. -/
theorem parameter_positive_odd
    (e m t V : Int)
    (he : e >= 3)
    (heOdd : e % 2 = 1)
    (ht : t = 1 ∨ t = -1)
    (hVpos : V > 0)
    (hVeven : V % 2 = 0)
    (hV : V = e * m + t) :
    m > 0 ∧ m % 2 = 1 := by
  omega

end CofactorMatrixAgent14
