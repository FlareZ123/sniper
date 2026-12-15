import Lean

/-! Scalar arithmetic core for the near-six-log four-cycle exclusion.
No prime-order theory, real asymptotics, or interpolation is assumed formalized here.
-/
namespace PrimeFourCycle144

theorem pow2_mod5_parity (n : Nat) :
    (n % 2 = 0 → 2^n % 5 = 1 ∨ 2^n % 5 = 4) ∧
    (n % 2 = 1 → 2^n % 5 = 2 ∨ 2^n % 5 = 3) := by
  induction n with
  | zero => decide
  | succ n ih =>
    constructor
    · intro he
      have ho : n % 2 = 1 := by omega
      rcases ih.2 ho with h | h <;>
        rw [Nat.pow_succ, Nat.mul_mod, h] <;> decide
    · intro ho
      have he : n % 2 = 0 := by omega
      rcases ih.1 he with h | h <;>
        rw [Nat.pow_succ, Nat.mul_mod, h] <;> decide

theorem odd_power_not_minus_one (n : Nat) (hn : n % 2 = 1) :
    ¬ 5 ∣ (2^n + 1) := by
  intro h
  have hm := Nat.dvd_iff_mod_eq_zero.mp h
  rw [Nat.add_mod] at hm
  rcases (pow2_mod5_parity n).2 hn with h | h <;> omega

theorem odd_power_not_plus_one (n : Nat) (hn : n % 2 = 1) :
    ¬ 5 ∣ (2^n - 1) := by
  intro h
  have hp : 1 ≤ 2^n := Nat.one_le_pow n 2 (by decide)
  obtain ⟨k,hk⟩ := h
  have he : 2^n = 5*k+1 := by omega
  have hm : 2^n % 5 = 1 := by omega
  rcases (pow2_mod5_parity n).2 hn with h | h <;> omega

-- The asymptotic ratio F/U -> 4 is used only via this finite corridor.
theorem ratio_forces_five (F U N J V : Nat)
    (hU : 0 < U) (hN : 16 ≤ N)
    (hlo : 39*U ≤ 10*F) (hhi : 10*F ≤ 41*U)
    (hs : F+U = N*V)
    (hj : J*U = N+1 ∨ J*U+1 = N) : J*V = 5 := by
  have hv : 16*V ≤ N*V := Nat.mul_le_mul_right V hN
  have hv2 : 2*V ≤ U := by omega
  have hmul : (J*V)*U = (J*U)*V := by
    rw [Nat.mul_assoc, Nat.mul_comm V U, ← Nat.mul_assoc]
  have hb : 4*U < (J*V)*U ∧ (J*V)*U < 6*U := by
    rcases hj with hj | hj
    · rw [hmul, hj, Nat.add_mul, Nat.one_mul]
      omega
    · have h : (J*U)*V + V = N*V := by
        calc
          (J*U)*V + V = (J*U+1)*V := by rw [Nat.add_mul, Nat.one_mul]
          _ = N*V := by rw [hj]
      rw [hmul]
      omega
  have h1 : 4 < J*V := Nat.lt_of_mul_lt_mul_right hb.1
  have h2 : J*V < 6 := Nat.lt_of_mul_lt_mul_right hb.2
  omega

theorem five_factor_split (t U J V : Nat) (ht : t % 2 = 1)
    (hJ : 0 < J) (hV : 0 < V) (hp : J*V = 5)
    (hj : J*U = 2^t+1 ∨ J*U+1 = 2^t) : J=1 ∧ V=5 := by
  have hJle : J ≤ 5 := by
    have h := Nat.mul_le_mul_left J (show 1 ≤ V by omega)
    simpa [hp] using h
  have hc : J=1 ∨ J=2 ∨ J=3 ∨ J=4 ∨ J=5 := by omega
  rcases hc with h | h | h | h | h
  · subst J; omega
  · subst J; omega
  · subst J; omega
  · subst J; omega
  · subst J
    rcases hj with hj | hj
    · exact False.elim (odd_power_not_minus_one t ht ⟨U, by omega⟩)
    · exact False.elim (odd_power_not_plus_one t ht ⟨U, by omega⟩)

theorem residual_impossible (t u F U J V : Nat)
    (ht : t % 2 = 1) (hu : u % 2 = 1)
    (hU : 0 < U) (hJ : 0 < J) (hV : 0 < V) (htbig : 16 ≤ 2^t)
    (hlo : 39*U ≤ 10*F) (hhi : 10*F ≤ 41*U)
    (hs : F+U = 2^t*V)
    (hj : J*U = 2^t+1 ∨ J*U+1 = 2^t)
    (hdiv : 2^t*V ∣ 2^t*(2^u+1)) : False := by
  have hp := ratio_forces_five F U (2^t) J V hU htbig hlo hhi hs hj
  have hv := (five_factor_split t U J V ht hJ hV hp hj).2
  have hpow : 0 < 2^t := Nat.pow_pos (by decide)
  rw [hv] at hdiv
  have hd := Nat.dvd_of_mul_dvd_mul_left hpow hdiv
  exact odd_power_not_minus_one u hu hd

#print axioms pow2_mod5_parity
#print axioms odd_power_not_minus_one
#print axioms odd_power_not_plus_one
#print axioms ratio_forces_five
#print axioms five_factor_split
#print axioms residual_impossible
end PrimeFourCycle144
