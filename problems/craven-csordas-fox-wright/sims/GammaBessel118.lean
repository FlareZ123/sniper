import Std

namespace GammaBessel118

-- Algebraic portion of the normalized Gauss density coefficients.
def cstep (a j : Rat) : Rat := (j + a) * (j + 1 - a) - j * (j + 1)

theorem gauss_increment (a j : Rat) : cstep a j = a * (1 - a) := by
  unfold cstep
  grind

theorem gauss_ratio_growth (a j : Rat) (ha : 0 < a) (ha1 : a < 1) (_hj : 0 < j) :
    j * (j + 1) < (j + a) * (j + 1 - a) := by
  have h : 0 < a * (1 - a) := Rat.mul_pos ha (by grind)
  grind [cstep, gauss_increment]

-- The rational bounds used for the global Bessel envelope and sign test.
theorem small_bessel_envelope_bound : (7/12 : Rat)^2 * 2 < 1 := by grind

theorem sonin_at_two_bound : 2 * (7/12 : Rat)^2 + (2 * (1/4 : Rat)^2)/(13/16) < 1 := by grind

theorem sonin_lower_bound : (13/22 : Rat) > (3/4 : Rat)^2 := by grind

theorem envelope_constant_bound : (26/15 : Rat) * (19/14) * (50/157) < 3/4 := by grind

theorem envelope_transfer (a b c : Rat) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c)
    (ha' : a <= 26/15) (hb' : b <= 19/14) (hc' : c <= 50/157) :
    a*b*c < 3/4 := by
  have h1 : a*b <= (26/15 : Rat)*(19/14) := by
    have h' : a*b <= (26/15 : Rat)*b := Rat.mul_le_mul_of_nonneg_right ha' hb
    have h'' : (26/15 : Rat)*b <= (26/15 : Rat)*(19/14) := Rat.mul_le_mul_of_nonneg_left hb' (by grind)
    exact Rat.le_trans h' h''
  have h2 : (a*b)*c <= ((26/15 : Rat)*(19/14))*c := Rat.mul_le_mul_of_nonneg_right h1 hc
  have h3 : ((26/15 : Rat)*(19/14))*c <= ((26/15 : Rat)*(19/14))*(50/157) :=
    Rat.mul_le_mul_of_nonneg_left hc' (by grind)
  have h4 := envelope_constant_bound
  grind

-- Exact sign obligations: I_+ - I_- = 1, and domination of the integral
-- correction in each direction, with the normalization B/B0 >= 1.
theorem positive_sample (B B0 u correction Ip Im : Rat)
    (hB0 : 0 < B0) (hB : B0 <= B)
    (hI : Ip = Im + 1) (hu : 2*Ip < B0*u)
    (hc : -2*Im <= B0*correction) :
    1 - B*(u+correction)/2 < 0 := by
  have hpos : 2 < B0 * (u + correction) := by grind
  have hp : 0 < B0*(u+correction) := by grind
  have huc : 0 < u + correction := (Rat.mul_pos_iff_of_pos_left hB0).mp hp
  have hmul := Rat.mul_le_mul_of_nonneg_right hB (Rat.le_of_lt huc)
  grind

theorem negative_sample (B B0 u correction Ip : Rat)
    (hB0 : 0 < B0) (hB : B0 <= B)
    (hu : 2*Ip < B0*(-u)) (hc : B0*correction <= 2*Ip) :
    1 < 1 - B*(u+correction)/2 := by
  have hneg : B0*(u+correction) < 0 := by grind
  have huc : u+correction < 0 := (Rat.mul_neg_iff_of_pos_left hB0).mp hneg
  have hBn : 0 < B := by grind
  have hmul : B*(u+correction) < 0 := (Rat.mul_neg_iff_of_pos_left hBn).mpr huc
  grind

-- A finite residue expansion has negative imaginary part in the upper half
-- plane.  Here each positive c is the residue divided by the squared distance.
def residueImag (y : Rat) : List Rat -> Rat
  | [] => 0
  | c :: cs => -c*y + residueImag y cs

theorem residueImag_nonpos (y : Rat) (hy : 0 <= y) (cs : List Rat)
    (hc : ∀ c ∈ cs, 0 <= c) : residueImag y cs <= 0 := by
  induction cs with
  | nil => simp [residueImag]
  | cons c cs ih =>
    have hc0 : 0 <= c := hc c (by simp)
    have hcs : ∀ d ∈ cs, 0 <= d := fun d hd => hc d (by simp [hd])
    have htail := ih hcs
    have hprod := Rat.mul_nonneg hc0 hy
    simp [residueImag]
    grind

theorem residueImag_strict (y c : Rat) (hy : 0 < y) (hc : 0 < c) (cs : List Rat)
    (hcs : ∀ d ∈ cs, 0 <= d) : residueImag y (c::cs) < 0 := by
  have htail := residueImag_nonpos y (Rat.le_of_lt hy) cs hcs
  have hprod := Rat.mul_pos hc hy
  simp [residueImag]
  grind

#print axioms gauss_increment
#print axioms gauss_ratio_growth
#print axioms small_bessel_envelope_bound
#print axioms sonin_at_two_bound
#print axioms sonin_lower_bound
#print axioms envelope_constant_bound
#print axioms envelope_transfer
#print axioms positive_sample
#print axioms negative_sample
#print axioms residueImag_nonpos
#print axioms residueImag_strict

end GammaBessel118
