import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace IRDCSHigh70
/-- Integer endpoint weights; only the outer 243 points at each end cost. -/
def pointPrice (x : Nat) : Nat := (244-x) + (x-1757)
/-- The gap between a maximal row's first and last entries. -/
def span (d : Nat) : Nat :=
  if d ≤ 285 then 7*d
  else if d ≤ 333 then 6*d
  else if d ≤ 399 then 5*d
  else 4*d
/-- Nonnegative modulus tariffs for 223..499. -/
def modulusPrice (d : Nat) : Nat := 1939-span d

def moduli : List Nat := (List.range 277).map (223+·)

theorem point_budget : ((List.range 2000).map (fun i => pointPrice (i+1))).sum = 59292 := by decide
theorem modulus_count : moduli.length = 277 := by decide
theorem modulus_budget : (moduli.map modulusPrice).sum = 36557 := by decide
theorem total_budget : 59292 + 36557 = 95849 := by omega
theorem strict_below_225 : 95849 < 225*426 := by omega

theorem endpoint_dual (a t : Nat) :
  426 ≤ pointPrice a + pointPrice (a+t) + (1939-t) := by
  unfold pointPrice
  omega

theorem row_8 (a d : Nat) (h : 223 ≤ d ∧ d ≤ 285) :
  426 ≤ pointPrice a + pointPrice (a+7*d) + modulusPrice d := by
  have hs : span d = 7*d := by simp [span, h.2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (7*d)
theorem row_7 (a d : Nat) (h : 286 ≤ d ∧ d ≤ 333) :
  426 ≤ pointPrice a + pointPrice (a+6*d) + modulusPrice d := by
  have h0 : ¬d ≤ 285 := by omega
  have hs : span d = 6*d := by simp [span, h0, h.2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (6*d)
theorem row_6 (a d : Nat) (h : 334 ≤ d ∧ d ≤ 399) :
  426 ≤ pointPrice a + pointPrice (a+5*d) + modulusPrice d := by
  have h0 : ¬d ≤ 285 := by omega
  have h1 : ¬d ≤ 333 := by omega
  have hs : span d = 5*d := by simp [span, h0, h1, h.2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (5*d)
theorem row_5 (a d : Nat) (h : 400 ≤ d ∧ d ≤ 499) :
  426 ≤ pointPrice a + pointPrice (a+4*d) + modulusPrice d := by
  have h0 : ¬d ≤ 285 := by omega
  have h1 : ¬d ≤ 333 := by omega
  have h2 : ¬d ≤ 399 := by omega
  have hs : span d = 4*d := by simp [span, h0, h1, h2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (4*d)

theorem chosen_max_count (K : Nat) (h : 426*K ≤ 95849) : K ≤ 224 := by omega
theorem missing_capacity (K : Nat) (h : K ≤ 224) : 53 ≤ 277-K := by omega
theorem high_modulus_count (H : Nat) (h : 2000 ≤ 36 + (1740-53) + 4*H) : 70 ≤ H := by omega
end IRDCSHigh70
#print axioms IRDCSHigh70.point_budget
#print axioms IRDCSHigh70.modulus_budget
#print axioms IRDCSHigh70.endpoint_dual
#print axioms IRDCSHigh70.row_8
#print axioms IRDCSHigh70.row_7
#print axioms IRDCSHigh70.row_6
#print axioms IRDCSHigh70.row_5
#print axioms IRDCSHigh70.high_modulus_count
