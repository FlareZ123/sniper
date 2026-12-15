import Std
namespace UnitModulus147

def halfFloor (H d : Nat) : Nat := (H + d) / (2*d)

theorem halfFloor_shift (H d q : Nat) (hd : 0 < d)
    (H' : Nat) (hshift : H' = H + 4*d*q) :
    halfFloor H' d = halfFloor H d + 2*q := by
  dsimp [halfFloor]
  rw [hshift]
  have hden : 0 < 2*d := by omega
  have hnum : H + 4*d*q + d = (H+d) + (2*d)*(2*q) := by
    simp [Nat.mul_comm, Nat.mul_left_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  rw [hnum, Nat.add_mul_div_left (H+d) (2*q) hden]

theorem halfFloor_parity_shift (H d q : Nat) (hd : 0 < d)
    (H' : Nat) (hshift : H' = H + 4*d*q) :
    halfFloor H' d % 2 = halfFloor H d % 2 := by
  rw [halfFloor_shift H d q hd H' hshift]
  omega

theorem dyadic_shift (d P e : Nat) (he : 2 ≤ e)
    (hdiv : d ∣ 2^P - 1) :
    ∃ q, 2^(e+P) = 2^e + 4*d*q := by
  obtain ⟨q,hq⟩ := hdiv
  have hpow : 2^(e+P) = 2^e * 2^P := by rw [Nat.pow_add]
  have hfactor : 2^(e+P) - 2^e = 2^e * (2^P - 1) := by
    rw [hpow]
    calc
      2^e * 2^P - 2^e = 2^e * 2^P - 2^e * 1 := by simp
      _ = 2^e * (2^P - 1) := (Nat.mul_sub_left_distrib (2^e) (2^P) 1).symm
  have heq : e = (e-2)+2 := by omega
  have hpow2 : 2^e = 4 * 2^(e-2) := by
    rw [heq, Nat.pow_add]
    simp [Nat.mul_comm]
  have hp : 1 ≤ 2^P := Nat.one_le_iff_ne_zero.mpr (by
    have hp0 : 0 < 2^P := Nat.pow_pos (by decide : 0 < 2)
    omega)
  have hle : 2^e ≤ 2^(e+P) := by
    calc
      2^e = 2^e * 1 := by simp
      _ ≤ 2^e * 2^P := Nat.mul_le_mul_left _ hp
      _ = 2^(e+P) := hpow.symm
  have hdiff := Nat.eq_add_of_sub_eq hle hfactor
  refine ⟨2^(e-2)*q, ?_⟩
  have hdiff' : 2^(e+P) = 2^e*(d*q) + 2^e := by
    simpa [hq, Nat.add_comm] using hdiff
  calc
    2^(e+P) = 2^e*(d*q) + 2^e := hdiff'
    _ = 2^e + 4*d*(2^(e-2)*q) := by
      rw [hpow2]
      ac_rfl

theorem halfFloor_dyadic_period (d P e : Nat) (hd : 0 < d) (he : 2 ≤ e)
    (hdiv : d ∣ 2^P - 1) :
    halfFloor (2^(e+P)) d % 2 = halfFloor (2^e) d % 2 := by
  obtain ⟨q,hq⟩ := dyadic_shift d P e he hdiv
  exact halfFloor_parity_shift (2^e) d q hd (2^(e+P)) hq

theorem floorPair_dyadic_period (d1 d2 P e : Nat)
    (hd1 : 0 < d1) (hd2 : 0 < d2) (he : 2 ≤ e)
    (h1 : d1 ∣ 2^P - 1) (h2 : d2 ∣ 2^P - 1) :
    (halfFloor (2^(e+P)) d1 + halfFloor (2^(e+P)) d2) % 2 =
      (halfFloor (2^e) d1 + halfFloor (2^e) d2) % 2 := by
  have hA := halfFloor_dyadic_period d1 P e hd1 he h1
  have hB := halfFloor_dyadic_period d2 P e hd2 he h2
  omega
end UnitModulus147
#print axioms UnitModulus147.halfFloor_shift
#print axioms UnitModulus147.halfFloor_parity_shift
#print axioms UnitModulus147.dyadic_shift
#print axioms UnitModulus147.halfFloor_dyadic_period
#print axioms UnitModulus147.floorPair_dyadic_period


namespace UnitModulus147
theorem pell_99_70 : 99^2 = 2*70^2 + 1 := by decide
theorem c35_floor_lower : 197^2 < 2*140^2 := by decide
theorem c35_floor_upper : 2*140^2 < 198^2 := by decide
theorem c35_rational_sqrt_lower : 395979^2 < 2*280000^2 := by decide
theorem c35_inverse_modulus : (22*8) % 35 = 1 := by decide
theorem c35_lower_segment_nonempty_bound : 70*83*1979 < 236*2^16 := by decide
theorem c35_upper_segment_nonempty_bound : 70*477 < 2^16 := by decide
end UnitModulus147
#print axioms UnitModulus147.pell_99_70
#print axioms UnitModulus147.c35_floor_lower
#print axioms UnitModulus147.c35_floor_upper
#print axioms UnitModulus147.c35_rational_sqrt_lower
#print axioms UnitModulus147.c35_inverse_modulus
#print axioms UnitModulus147.c35_lower_segment_nonempty_bound
#print axioms UnitModulus147.c35_upper_segment_nonempty_bound
