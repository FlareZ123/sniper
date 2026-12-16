import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace IRDCSHigh59

/-- Integer point weights supported on the first and last 36 points. -/
def pointPrice (x : Nat) : Nat := (37-x) + (x-1964)

/-- Modulus tariffs for 51 potentially maximally occupied moduli. -/
def modulusPrice (d : Nat) : Nat :=
  if 223 ≤ d ∧ d ≤ 228 then 61
  else if 278 ≤ d ∧ d ≤ 285 then 1988-7*d
  else if 324 ≤ d ∧ d ≤ 333 then 1988-6*d
  else if 388 ≤ d ∧ d ≤ 399 then 1988-5*d
  else if 485 ≤ d ∧ d ≤ 499 then 1988-4*d
  else 0

def moduli : List Nat :=
  ((List.range 6).map (223+·)) ++
  ((List.range 8).map (278+·)) ++
  ((List.range 10).map (324+·)) ++
  ((List.range 12).map (388+·)) ++
  ((List.range 15).map (485+·))

-- The exact total is 2596/61, strictly below 43.
theorem point_budget : ((List.range 2000).map (fun i => pointPrice (i+1))).sum = 1332 := by
  decide

theorem moduli_count : moduli.length = 51 := by decide

theorem modulus_budget : (moduli.map modulusPrice).sum = 1264 := by
  decide

theorem total_budget : 1332 + 1264 = 2596 := by omega

theorem strict_below_43 : 2596 < 61*43 := by omega

-- Endpoint weights cover any shift t whenever the modulus tariff absorbs the gap.
theorem endpoint_dual (a t v : Nat) (hv : 1988 ≤ t+v) :
  61 ≤ pointPrice a + pointPrice (a+t) + v := by
  unfold pointPrice
  omega

theorem row_8 (a d : Nat) (h : 278 ≤ d ∧ d ≤ 285) :
  61 ≤ pointPrice a + pointPrice (a+7*d) + modulusPrice d := by
  have h0 : ¬ (223 ≤ d ∧ d ≤ 228) := by omega
  have hp : modulusPrice d = 1988 - 7*d := by
    simp [modulusPrice, h0, h]
  rw [hp]
  exact endpoint_dual a (7*d) (1988-7*d) (by omega)

theorem row_7 (a d : Nat) (h : 324 ≤ d ∧ d ≤ 333) :
  61 ≤ pointPrice a + pointPrice (a+6*d) + modulusPrice d := by
  have h0 : ¬ (223 ≤ d ∧ d ≤ 228) := by omega
  have h1 : ¬ (278 ≤ d ∧ d ≤ 285) := by omega
  have hp : modulusPrice d = 1988 - 6*d := by
    simp [modulusPrice, h0, h1, h]
  rw [hp]
  exact endpoint_dual a (6*d) (1988-6*d) (by omega)

theorem row_6 (a d : Nat) (h : 388 ≤ d ∧ d ≤ 399) :
  61 ≤ pointPrice a + pointPrice (a+5*d) + modulusPrice d := by
  have h0 : ¬ (223 ≤ d ∧ d ≤ 228) := by omega
  have h1 : ¬ (278 ≤ d ∧ d ≤ 285) := by omega
  have h2 : ¬ (324 ≤ d ∧ d ≤ 333) := by omega
  have hp : modulusPrice d = 1988 - 5*d := by
    simp [modulusPrice, h0, h1, h2, h]
  rw [hp]
  exact endpoint_dual a (5*d) (1988-5*d) (by omega)

theorem row_5 (a d : Nat) (h : 485 ≤ d ∧ d ≤ 499) :
  61 ≤ pointPrice a + pointPrice (a+4*d) + modulusPrice d := by
  have h0 : ¬ (223 ≤ d ∧ d ≤ 228) := by omega
  have h1 : ¬ (278 ≤ d ∧ d ≤ 285) := by omega
  have h2 : ¬ (324 ≤ d ∧ d ≤ 333) := by omega
  have h3 : ¬ (388 ≤ d ∧ d ≤ 399) := by omega
  have hp : modulusPrice d = 1988 - 4*d := by
    simp [modulusPrice, h0, h1, h2, h3, h]
  rw [hp]
  exact endpoint_dual a (4*d) (1988-4*d) (by omega)

theorem row_8_low (a d : Nat) (h : 223 ≤ d ∧ d ≤ 228) :
  61 ≤ pointPrice a + pointPrice (a+7*d) + modulusPrice d := by
  have hp : modulusPrice d = 61 := by simp [modulusPrice, h]
  rw [hp]
  omega

theorem high_modulus_count (H : Nat) (h : 2000 ≤ 1767 + 4*H) : 59 ≤ H := by
  omega

end IRDCSHigh59
#print axioms IRDCSHigh59.point_budget
#print axioms IRDCSHigh59.modulus_budget
#print axioms IRDCSHigh59.row_8
#print axioms IRDCSHigh59.row_7
#print axioms IRDCSHigh59.row_6
#print axioms IRDCSHigh59.row_5
#print axioms IRDCSHigh59.high_modulus_count
