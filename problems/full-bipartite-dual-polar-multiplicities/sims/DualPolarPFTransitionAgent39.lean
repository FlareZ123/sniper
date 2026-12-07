import Std

namespace DualPolarPFTransitionAgent39

set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

-- Exact scalar subcertificates, not a formalization of the analytic proof.
-- Positive-denominator cross-multiplications of the rational inequalities.
theorem delta_ratio_budget : (140570 : Nat) < 2 * 77077 := by decide

theorem sine_lower_budget : (43 : Nat) * 25 > 16 * 66 := by decide

theorem t_derivative_budget : (11 : Nat) * 33 > 2 * (14 * 11 + 4) := by decide

theorem gap_budget : (4 : Nat) * (11^2 - 8*11 - 1) > 11^2 := by decide

theorem A_lower_budget : (20 : Nat) * 11^2 > 70*11 + 60 + 13*11^2 := by decide

theorem B_lower_budget : (5 : Nat)*(3*11-2) > 14*11 := by decide

theorem lambda2_lower_budget : (18 : Nat)*11 + 12 < 2*121 := by decide

theorem K_budget : (33 : Nat)^4 < 2*32^4 := by decide

theorem derivative_budget : (18 : Nat)*3^9*(512+25*9)*4 < 32^9 := by decide

theorem endpoint_budget : (18 : Nat)*3^9*44*45 < 4*32^9 := by decide

theorem original_error_budget : (19 : Nat)*3^9*10*16 < 4*32^9 := by decide

def hStep (hs : List Int) : List Int :=
  (133 * hs.getD 0 0 - 4256 * hs.getD 1 0 + 7987 * hs.getD 2 0 -
     4256 * hs.getD 3 0 + 133 * hs.getD 4 0 - hs.getD 5 0) :: hs

def hs : List Int := (List.range 13).foldl (fun h _ => hStep h) [1]

def h (j : Nat) : Int := hs.reverse.getD j 0

def C11 : Int :=
  h 11 * (h 11 * h 11 - h 12 * h 10) -
  h 12 * (h 10 * h 11 - h 12 * h 9) +
  h 13 * (h 10 * h 10 - h 11 * h 9)

theorem exact_C11 : C11 = -331088933230336596078108769006460332000 := by decide

theorem C11_negative : C11 < 0 := by
  rw [exact_C11]
  decide

#print axioms delta_ratio_budget
#print axioms derivative_budget
#print axioms endpoint_budget
#print axioms exact_C11
#print axioms C11_negative

end DualPolarPFTransitionAgent39
