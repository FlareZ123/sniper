import Lean

/-! Exact rational audit of the sharpened m >= 14 r^2 constants.
The exponential-series estimates and all combinatorial/analytic lemmas are
proved in the accompanying manuscript; this file checks their rational core. -/

def expNum (a b : Nat) := 2*b*(3*b-a) + 2*a*(3*b-a) + 3*a^2
def expDen (a b : Nat) := 2*b*(3*b-a)

theorem exp_x_bound_exact : expNum 1 13 = 1067 ∧ expDen 1 13 = 988 := by decide

theorem exp_z1_bound_exact :
    expNum 3043 12844 * 911641432 = 1155407033 * expDen 3043 12844 := by decide

theorem exp_z2_bound_exact :
    expNum 4031 12844 * 886261688 = 1213155633 * expDen 4031 12844 := by decide

theorem generic_charge_exact : 13 * 911641432 = 11851338616 := by decide

theorem bad_argument_exact : 3 * 13 * 988 + 1067 = 39599 := by decide

theorem nongeneric_good_charge_exact :
    27 * 1213155633 * 39599 * 3847503050787136 =
      1297073247601509 * 26 * 886261688 * 166972 := by decide

theorem nongeneric_bad_charge_exact :
    115^3 * 27 * 1067 * 3611938304 =
      1622773625 * 156^3 * 26 * 988 := by decide

-- 1 + 15T + 25T^2 + 10T^3 + T^4 = 1973985287/169^4, T=14/169.
theorem newton_polynomial_exact :
    169^4 + 15 * 14 * 169^3 + 25 * 14^2 * 169^2 +
      10 * 14^3 * 169 + 14^4 = 1973985287 := by decide

theorem newton_loss_exact :
    13 * 1973985287 * 19452040270 =
      1973985287 * 2 * 155 * 815730721 := by decide

-- Exact sum of G=1155407033/11851338616, B=1297073247601509/3847503050787136,
-- E=1622773625/3611938304, and L=1973985287/19452040270.
def sumNum : Nat :=
  1155407033 * 3847503050787136 * 3611938304 * 19452040270 +
  1297073247601509 * 11851338616 * 3611938304 * 19452040270 +
  1622773625 * 11851338616 * 3847503050787136 * 19452040270 +
  1973985287 * 11851338616 * 3847503050787136 * 3611938304

def sumDen : Nat := 11851338616 * 3847503050787136 * 3611938304 * 19452040270

theorem total_charge_exact :
    sumNum * 2201089856602480872404480 =
      2168893690370504706302173 * sumDen := by decide

theorem total_charge_strictly_below_one :
    2168893690370504706302173 < 2201089856602480872404480 := by decide
