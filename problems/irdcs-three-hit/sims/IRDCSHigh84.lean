import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace IRDCSHigh84

/-- Integer point price, supported on the outer 350 points of [1,2000]. -/
def pointPrice (x : Nat) : Nat := (351-x) + (x-1650)
/-- Maximum admissible non-nine hit count for a middle-band modulus. -/
def kmax (d : Nat) : Nat :=
  if d ≤ 285 then 8
  else if d ≤ 333 then 7
  else if d ≤ 399 then 6
  else if d ≤ 499 then 5
  else 4
/-- Credit sufficient for a full k-point row at a fixed modulus. -/
def rowCredit (d k : Nat) : Nat := 373*k - ((k-1)*d-1299)
/-- Nonnegative modulus allowance covers either possible full row size. -/
def modulusCredit (d : Nat) : Nat :=
  max (rowCredit d (kmax d)) (rowCredit d (kmax d-1))
def moduli : List Nat := (List.range 278).map (223+·)

theorem point_budget : ((List.range 2000).map (fun i => pointPrice (i+1))).sum = 122850 := by
  decide
theorem moduli_count : moduli.length = 278 := by decide
theorem modulus_budget : (moduli.map modulusCredit).sum = 513749 := by
  decide
theorem total_budget : 122850 + 513749 = 636599 := by omega

theorem point_endpoints (a t : Nat) : t-1299 ≤ pointPrice a+pointPrice (a+t) := by
  unfold pointPrice
  omega

theorem price_row (a d k : Nat) :
  373*k ≤ pointPrice a + pointPrice (a+(k-1)*d) + rowCredit d k := by
  have h := point_endpoints a ((k-1)*d)
  unfold rowCredit
  omega

theorem permitted_row (a d k : Nat)
  (h : k=kmax d ∨ k+1=kmax d) :
  373*k ≤ pointPrice a + pointPrice (a+(k-1)*d) + modulusCredit d := by
  rcases h with hk | hk
  · subst k
    have hb := price_row a d (kmax d)
    have hp := Nat.le_max_left (rowCredit d (kmax d)) (rowCredit d (kmax d-1))
    dsimp [modulusCredit]
    omega
  · have hs : k=kmax d-1 := by omega
    subst k
    have hb := price_row a d (kmax d-1)
    have hp := Nat.le_max_right (rowCredit d (kmax d)) (rowCredit d (kmax d-1))
    dsimp [modulusCredit]
    omega

theorem high_endpoint (a d : Nat) :
  3*d ≤ pointPrice a+pointPrice (a+3*d)+1299 := by
  unfold pointPrice
  omega

theorem low_endpoint (a d : Nat) :
  8*d ≤ pointPrice a+pointPrice (a+8*d)+1299 := by
  unfold pointPrice
  omega

-- The denominator-cleared exact scalar contradiction, using only two explicit
-- hypotheses supplied by the mathematically proved disjoint-cover aggregation.
theorem high84_scalar (H Q : Int) (hH : 0 ≤ H) (_hQ : 0 ≤ Q)
  (cover : Q+4*H=1964)
  (price : 2*373*Q+2*1284+402*H+3*H*(H+1) ≤ 2*636599) : 84 ≤ H := by
  by_cases hh : 84 ≤ H
  · exact hh
  ·
    have h83 : H ≤ 83 := by omega
    have hprod : 0 ≤ (83-H)*(2579-3*(H+83)) :=
      Int.mul_nonneg (by omega) (by omega)
    have hq : 3*H*(H+1)-2582*H+194514 ≤ 0 := by omega
    have heq : (83-H)*(2579-3*(H+83))+1124 =
        3*H*(H+1)-2582*H+194514 := by
      have hx : H*(3*H)=3*(H*H) := by
        rw [←Int.mul_assoc, Int.mul_comm H 3, Int.mul_assoc]
      simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_assoc]
      rw [hx]
      omega
    omega

end IRDCSHigh84
#print axioms IRDCSHigh84.point_budget
#print axioms IRDCSHigh84.modulus_budget
#print axioms IRDCSHigh84.permitted_row
#print axioms IRDCSHigh84.high84_scalar
