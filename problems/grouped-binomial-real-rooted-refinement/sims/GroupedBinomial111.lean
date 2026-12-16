import Std

namespace GroupedBinomial111
-- Exact integer cross-multiplications; no numerical log/exp claims.
-- A=3721/8000, B=1369/1728, D=169000000/2682841, C1=34012224/987049.
abbrev an : Int := 3721
abbrev ad : Int := 8000
abbrev bn : Int := 1369
abbrev bd : Int := 1728
abbrev dn : Int := 169000000
abbrev dd : Int := 2682841
abbrev cn : Int := 34012224
abbrev cd : Int := 987049

theorem scales : 0 < an ∧ 0 < ad ∧ 0 < bn ∧ 0 < bd ∧ an*bd < bn*ad := by decide
theorem scales_from_s : (125-64 : Int)^2 * ad = an*125*64 := by decide
theorem scales_from_v : (64-27 : Int)^2 * bd = bn*64*27 := by decide
theorem first_moment : dn*an*cd*bd - cn*bn*dd*ad = 2*dd*ad*cd*bd := by decide
theorem second_moment : dn*an^2*cd*bd^2 - cn*bn^2*dd*ad^2 = -8*dd*ad^2*cd*bd^2 := by decide
theorem finite_difference_coefficients : 0 < cn ∧ 0 < cd ∧ cn < 35*cd ∧
  0 < dn ∧ 0 < dd ∧ dn < 64*dd := by decide
theorem strict_margin :
  100*(dn*81*cd*144 - cn*49*dd*400 - dd*400*cd*144) > 3*dd*400*cd*144 := by decide
theorem weight_sum : 20*(dd*cd+4*cn*dd+4*dn*cd) < 8000*dd*cd := by decide
theorem small_coeff_bounds :
  (3^3*240 : Nat) < 30^2*2^3 ∧ 80640 < 2^2*40^3 := by decide
theorem cutoff_margin : (8000 : Nat)*25 < 10^9/100 := by decide
theorem arc_margin : (10^17 : Nat) > (20+1)*4*10^14 := by decide
theorem target_gap : (10^10 : Nat) > 8 + 4*10^9 := by decide
theorem maximum_gap : (6 : Nat)*10^31 < 10^36 := by decide

#print axioms scales
#print axioms scales_from_s
#print axioms scales_from_v
#print axioms first_moment
#print axioms second_moment
#print axioms finite_difference_coefficients
#print axioms strict_margin
#print axioms weight_sum
#print axioms small_coeff_bounds
#print axioms cutoff_margin
#print axioms arc_margin
#print axioms target_gap
#print axioms maximum_gap
end GroupedBinomial111
