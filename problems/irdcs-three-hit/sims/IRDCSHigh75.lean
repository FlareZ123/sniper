import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace IRDCSHigh75

def pointPrice (x : Nat) : Nat := (284-x) + (x-1717)
def span (d : Nat) : Nat :=
  if d ≤ 285 then 7*d
  else if d ≤ 333 then 6*d
  else if d ≤ 399 then 5*d
  else 4*d
def modulusPrice (d : Nat) : Nat := 1904-span d
def moduli : List Nat := (List.range 277).map (223+·)

theorem point_budget : ((List.range 2000).map (fun i => pointPrice (i+1))).sum = 80372 := by decide
theorem modulus_budget : (moduli.map modulusPrice).sum = 28912 := by decide
theorem total_budget : 80372+28912=109284 := by omega

theorem endpoint_dual (a t : Nat) :
  471 ≤ pointPrice a + pointPrice (a+t) + (1904-t) := by
  unfold pointPrice
  omega

theorem row_8 (a d : Nat) (h : 223 ≤ d ∧ d ≤ 285) :
  471 ≤ pointPrice a + pointPrice (a+7*d) + modulusPrice d := by
  have hs : span d = 7*d := by simp [span, h.2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (7*d)
theorem row_7 (a d : Nat) (h : 286 ≤ d ∧ d ≤ 333) :
  471 ≤ pointPrice a + pointPrice (a+6*d) + modulusPrice d := by
  have h0 : ¬d ≤ 285 := by omega
  have hs : span d = 6*d := by simp [span, h0, h.2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (6*d)
theorem row_6 (a d : Nat) (h : 334 ≤ d ∧ d ≤ 399) :
  471 ≤ pointPrice a + pointPrice (a+5*d) + modulusPrice d := by
  have h0 : ¬d ≤ 285 := by omega
  have h1 : ¬d ≤ 333 := by omega
  have hs : span d = 5*d := by simp [span, h0, h1, h.2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (5*d)
theorem row_5 (a d : Nat) (h : 400 ≤ d ∧ d ≤ 499) :
  471 ≤ pointPrice a + pointPrice (a+4*d) + modulusPrice d := by
  have h0 : ¬d ≤ 285 := by omega
  have h1 : ¬d ≤ 333 := by omega
  have h2 : ¬d ≤ 399 := by omega
  have hs : span d = 4*d := by simp [span, h0, h1, h2]
  rw [modulusPrice, hs]
  exact endpoint_dual a (4*d)

theorem high_endpoint (a d : Nat) :
  3*d ≤ pointPrice a + pointPrice (a+3*d) + 1433 := by
  unfold pointPrice
  omega
theorem low_endpoint (a d : Nat) :
  8*d ≤ pointPrice a + pointPrice (a+8*d) + 1433 := by
  unfold pointPrice
  omega

-- Denominator-cleared two-input scalar consequence of the cover and
-- price inequalities. The combinatorial inputs are proved in prose.
theorem high75_scalar (H K : Int) (hH : 0 ≤ H) (_hK : 0 ≤ K)
  (cover : 501 ≤ K+4*H)
  (price : 2*(471*K+748+67*H)+3*H*(H+1) ≤ 2*109284) : 75 ≤ H := by
  by_cases hh : 75 ≤ H
  · exact hh
  ·
    have h74 : H ≤ 74 := by omega
    have hprod : 0 ≤ (74-H)*(3631-3*(H+74)) :=
      Int.mul_nonneg (by omega) (by omega)
    have hq : 3*H*(H+1)-3634*H+254870 ≤ 0 := by omega
    have heq : (74-H)*(3631-3*(H+74))+2604 =
        3*H*(H+1)-3634*H+254870 := by
      have hx : H * (3*H) = 3*(H*H) := by
        rw [←Int.mul_assoc, Int.mul_comm H 3, Int.mul_assoc]
      simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_assoc]
      rw [hx]
      omega
    omega
end IRDCSHigh75
#print axioms IRDCSHigh75.point_budget
#print axioms IRDCSHigh75.modulus_budget
#print axioms IRDCSHigh75.row_8
#print axioms IRDCSHigh75.row_7
#print axioms IRDCSHigh75.row_6
#print axioms IRDCSHigh75.row_5
#print axioms IRDCSHigh75.high75_scalar
