import Std

/- The exact integer numerator is recovered from one residue once the
   reconstruction modulus strictly exceeds its a priori bound. -/
theorem residue_reconstruction
    (x bound modulus residue : Nat)
    (hx : x ≤ bound)
    (hbound : bound < modulus)
    (hmod : x % modulus = residue) :
    x = residue := by
  have hxmod : x < modulus := Nat.lt_of_le_of_lt hx hbound
  rw [Nat.mod_eq_of_lt hxmod] at hmod
  exact hmod

/- A power m0^r exceeds the numerator bound if m0 dominates 2^d
   and d*r reaches the bit-length exponent. -/
theorem power_modulus_exceeds
    (bound m0 bits d r : Nat)
    (hbound : bound < 2^bits)
    (hbits : bits ≤ d*r)
    (hbase : 2^d ≤ m0) :
    bound < m0^r := by
  have h1 : 2^bits ≤ 2^(d*r) := Nat.pow_le_pow_right (by omega) hbits
  have h2 : (2^d)^r ≤ m0^r := Nat.pow_le_pow_left hbase r
  rw [← Nat.pow_mul] at h2
  omega

/- Bitlength(X) = bits implies X < 2^bits; the power bound above
   therefore certifies the unique-reconstruction modulus. -/
theorem bitlength_reconstruction_bound
    (X m0 bits d r : Nat)
    (hX : X < 2^bits)
    (hbits : bits ≤ d*r)
    (hbase : 2^d ≤ m0) :
    X < m0^r :=
  power_modulus_exceeds X m0 bits d r hX hbits hbase
