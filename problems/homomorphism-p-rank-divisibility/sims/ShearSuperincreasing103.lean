import Std

namespace ShearSuperincreasing103

-- A common p-power divides both bases even when their exponents differ.
theorem common_remainder (q x y a b : Nat) (ha : a < q) (hb : b < q)
    (h : q*x+a = q*y+b) : a = b := by
  have hh := congrArg (fun z : Nat => z % q) h
  simpa [Nat.add_mod, Nat.mul_mod_right, Nat.mod_mod,
    Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] using hh

theorem pow_not_predecessor_multiple (p a b : Nat) (hp : 3 <= p) :
    p^b ≠ (p-1)*p^a := by
  intro h
  by_cases hab : a < b
  · have hh : b = a + (b-a) := by omega
    have hb : 0 < b-a := by omega
    have hpow : p^b = p^a * p^(b-a) := by rw [← Nat.pow_add, ← hh]
    have he : p^a * p^(b-a) = p^a * (p-1) := by
      rw [← hpow, h, Nat.mul_comm]
    have he' := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by omega : 0<p)) he
    have hge : p <= p^(b-a) := by
      calc
        p = p^1 := by simp
        _ <= p^(b-a) := Nat.pow_le_pow_right (by omega) (by omega)
    omega
  · have hh : p^b <= p^a := Nat.pow_le_pow_right (by omega) (by omega)
    have hgt : p^a < (p-1)*p^a := by
      have hp1 : 1 < p-1 := by omega
      have hpp : 0 < p^a := Nat.pow_pos (by omega)
      simpa using Nat.mul_lt_mul_of_pos_right hp1 hpp
    omega

-- Exact aggregate carry equations at two adjacent free bits, with variable bases.
theorem adjacent_carry_impossible (p a b q x y S0 S1 S2 S3 : Nat)
    (hp : 3 <= p) (h1 : p^a = q*x) (h2 : p^b = q*y)
    (hpos : 0 < S1) (hr0 : (p-1)*S0 < q) (hr1 : S1 < q) (hr2 : S2 < q)
    (eq1 : p^b*S2 + (p-1)*S0 = (p-1)*p^a*S1 + S1)
    (eq2 : p^a*S3 + (p-1)*S0 = (p-1)*p^a*S1 + S2) : False := by
  have er1 : (p-1)*S0 = S1 := by
    apply common_remainder q (y*S2) ((p-1)*x*S1) _ _ hr0 hr1
    simpa [h1,h2,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using eq1
  have er2 : (p-1)*S0 = S2 := by
    apply common_remainder q (x*S3) ((p-1)*x*S1) _ _ hr0 hr2
    simpa [h1,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using eq2
  have hs : S2 = S1 := by omega
  have ep : p^b*S1 = ((p-1)*p^a)*S1 := by
    rw [hs, er1] at eq1
    omega
  exact pow_not_predecessor_multiple p a b hp (Nat.eq_of_mul_eq_mul_right hpos ep)

#print axioms common_remainder
#print axioms pow_not_predecessor_multiple
#print axioms adjacent_carry_impossible

end ShearSuperincreasing103
