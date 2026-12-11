import Std

namespace OddLobeEffective66

-- Rational arithmetic behind the effective all-order proof. The analytic
-- series, graph identities, and exhaustive integer-interval run are separate.
def log2partial : Rat := ((List.range 5).foldl (fun (s : Rat) (j : Nat) => s + (1/3 : Rat)^(2*j+1) / ((2*j+1 : Nat) : Rat)) 0) * 2

def log2tail : Rat := 2 * (1/3 : Rat)^11 / (11 * (1-(1/3 : Rat)^2))

theorem log2_bounds : (693/1000 : Rat) < log2partial ∧ log2partial + log2tail < 694/1000 := by decide +kernel

theorem e_bound : (1+1+1/2+1/6+1/24+1/100 : Rat) < 11/4 := by decide +kernel

theorem exp_offset_bounds :
  (1+3/10 : Rat) = 13/10 ∧
  (1+3/10+9/200+(9/2000)/(1-3/40) : Rat) < 7/5 ∧
  (1-3/10+9/200-9/2000 : Rat) = 1481/2000 := by decide +kernel

theorem coth_bound : (1+12+72+288 : Rat) > 201 := by decide +kernel

theorem moment_constants :
  (1+6/6+7/36+1/216 : Rat) < 11/5 ∧
  (11/4 : Rat)*(30/1296+101/100*(11/80+7/144+1/72)) < 2/3 ∧
  (11/4 : Rat)*(18/1296+11/80+7/432) < 1/2 ∧
  (11/160 : Rat) < 1/12 := by decide +kernel

theorem initial_tilt_bounds :
  ((17*(693/1000)+3/10)/2 : Rat)*(1-2/16384) > 6 ∧
  ((17*(694/1000)+3/10)/2 : Rat) < 121/20 ∧
  ((121/20 : Rat)^2/16384) < 1/100 := by decide +kernel

theorem pressure_error_budget :
  (2/16 : Rat)/(1-1/400) < 1/7 ∧
  (1/7+1/72 : Rat) < 1/6 ∧
  (67/48+1/6+1/100+1/3888 : Rat) < 2 := by decide +kernel

theorem pressure_cutoff :
  (694/1000-1/2-(1481/2000)/2+2*(121/20)^4/16384 : Rat) < 0 := by decide +kernel

theorem threshold_cutoff :
  (3/10-(26/5)*(121/20)/16384-1/(4*16382)-(121/20)^4/16384 : Rat) > 0 := by decide +kernel

theorem interval_log_tail :
  2*(1/3 : Rat)^49/(49*(1-(1/3 : Rat)^2)) < 1/(2:Rat)^50 := by decide +kernel

#print axioms log2_bounds
#print axioms e_bound
#print axioms exp_offset_bounds
#print axioms coth_bound
#print axioms moment_constants
#print axioms initial_tilt_bounds
#print axioms pressure_error_budget
#print axioms pressure_cutoff
#print axioms threshold_cutoff
#print axioms interval_log_tail
end OddLobeEffective66
