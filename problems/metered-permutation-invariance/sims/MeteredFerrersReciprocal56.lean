import Std

/- The streamed transfer uses w = ceil(2^32/e) to replace division by e
   with a 32-bit reciprocal multiply.  This file proves the exact floor
   identity under the actual cap and divisor bounds. -/

theorem reciprocal_floor_exact (B e z w : Nat)
    (he : 0 < e) (hB : 0 < B)
    (hlo : B ≤ w * e)
    (hhi : w * e < B + e)
    (hz : z ≤ 2 * 32760 * e)
    (hsmall : 2 * 32760 * e * e < B) :
    (z * w) / B = z / e := by
  let q := z / e
  let r := z % e
  have hdiv : e * q + r = z := by
    dsimp [q, r]
    exact Nat.div_add_mod z e
  have hr : r < e := by dsimp [r]; exact Nat.mod_lt z he
  have hze : z * e < B := by
    have hz' := Nat.mul_le_mul_right e hz
    calc
      z * e ≤ (2 * 32760 * e) * e := by simpa [Nat.mul_assoc] using hz'
      _ = 2 * 32760 * e * e := by ac_rfl
      _ < B := hsmall
  have hqle : e * q ≤ z := by omega
  have hprodlo : q * B ≤ z * w := by
    calc
      q * B ≤ q * (w * e) := Nat.mul_le_mul_left q hlo
      _ = (e * q) * w := by ac_rfl
      _ ≤ z * w := Nat.mul_le_mul_right w hqle
  have hprodhi : z * w < (q + 1) * B := by
    by_cases hz0 : z = 0
    · have hq0 : q = 0 := by simp [q, hz0]
      rw [hz0, hq0]
      simp [hB]
    · have hzpos : 0 < z := by omega
      have hmult : z * (w * e) < z * (B + e) :=
        (Nat.mul_lt_mul_left hzpos).2 hhi
      have hr' : r + 1 ≤ e := by omega
      have hbound : z * B + B ≤ (q + 1) * B * e := by
        calc
          z * B + B = (e * q) * B + (r + 1) * B := by
            rw [← hdiv, Nat.add_mul]
            rw [Nat.succ_mul]
            simp [Nat.add_assoc]
          _ ≤ (e * q) * B + e * B :=
            Nat.add_le_add_left (Nat.mul_le_mul_right B hr') _
          _ = (e * q + e) * B := by
            rw [Nat.add_mul]
          _ = (e * (q + 1)) * B := by simp [Nat.mul_add]
          _ = (q + 1) * B * e := by ac_rfl
      have hupper : z * w * e < (q + 1) * B * e := by
        calc
          z * w * e = z * (w * e) := by ac_rfl
          _ < z * (B + e) := hmult
          _ = z * B + z * e := by rw [Nat.mul_add]
          _ < z * B + B := by omega
          _ ≤ (q + 1) * B * e := hbound
      have hupper' : (z * w) * e < ((q + 1) * B) * e := by
        simpa [Nat.mul_assoc] using hupper
      exact (Nat.mul_lt_mul_right he).1 hupper'
  have hdivlo : q ≤ (z * w) / B := (Nat.le_div_iff_mul_le hB).2 hprodlo
  have hdivhi : (z * w) / B < q + 1 := (Nat.div_lt_iff_lt_mul hB).2 hprodhi
  have hdivlo' : z / e ≤ (z * w) / B := by simpa [q] using hdivlo
  have hdivhi' : (z * w) / B < z / e + 1 := by simpa [q] using hdivhi
  omega

theorem reciprocal_32bit_safe (e : Nat) (he : e ≤ 28) :
    2 * 32760 * e * e < 2^32 := by
  have he2 : e * e ≤ 28 * 28 := by
    calc
      e * e ≤ 28 * e := Nat.mul_le_mul_right e he
      _ ≤ 28 * 28 := Nat.mul_le_mul_left 28 he
  have hbound := Nat.mul_le_mul_left (2 * 32760) he2
  have hbound' : 2 * 32760 * e * e ≤ 2 * 32760 * 28 * 28 := by
    calc
      2 * 32760 * e * e = 2 * 32760 * (e * e) := by ac_rfl
      _ ≤ 2 * 32760 * (28 * 28) := hbound
      _ = 2 * 32760 * 28 * 28 := by ac_rfl
  omega

def reciprocalMagic (B e : Nat) : Nat := (B + e - 1) / e

theorem reciprocal_magic_bounds (B e : Nat) (he : 0 < e) :
    B ≤ reciprocalMagic B e * e ∧ reciprocalMagic B e * e < B + e := by
  let q := (B + e - 1) / e
  let r := (B + e - 1) % e
  have hdiv : e * q + r = B + e - 1 := by
    dsimp [q, r]
    exact Nat.div_add_mod (B + e - 1) e
  have hr : r < e := by dsimp [r]; exact Nat.mod_lt _ he
  have hmul : e * q = q * e := Nat.mul_comm _ _
  have hdiv' : q * e + r = B + e - 1 := by rw [← hmul]; exact hdiv
  change B ≤ q * e ∧ q * e < B + e
  constructor <;> omega

theorem n28_reciprocal_magic_floor (e z : Nat)
    (he : 0 < e) (he28 : e ≤ 28)
    (hz : z ≤ 2 * 32760 * e) :
    (z * reciprocalMagic (2^32) e) / (2^32) = z / e := by
  have hB : 0 < 2^32 := by omega
  have hsmall : 2 * 32760 * e * e < 2^32 := reciprocal_32bit_safe e he28
  have hm := reciprocal_magic_bounds (2^32) e he
  exact reciprocal_floor_exact (2^32) e z (reciprocalMagic (2^32) e)
    he hB hm.1 hm.2 hz hsmall

#print axioms reciprocal_floor_exact
#print axioms reciprocal_magic_bounds
#print axioms reciprocal_32bit_safe
#print axioms n28_reciprocal_magic_floor
