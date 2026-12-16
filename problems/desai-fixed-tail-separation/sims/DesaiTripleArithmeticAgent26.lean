import Std

namespace DesaiTripleArithmeticAgent26

-- Exact scalar budgets from the uniform triple reduction.
def ratioNum (L j : Nat) : Nat :=
  (List.range j).foldl (fun x i => x*(L+i+1)) 1

def ratioDen (L N j : Nat) : Nat :=
  (List.range j).foldl (fun x i => x*(N-L-i)) 1

def budgetNum (L N j : Nat) : Nat :=
  ratioNum L 1 * ratioDen L N 2 * ratioDen L N j +
  3 * ratioNum L 2 * ratioDen L N 1 * ratioDen L N j +
  ratioNum L j * ratioDen L N 1 * ratioDen L N 2

def budgetDen (L N j : Nat) : Nat :=
  ratioDen L N 1 * ratioDen L N 2 * ratioDen L N j

theorem fiveBudgets :
    budgetNum 2 12 3 < budgetDen 2 12 3 ∧
    budgetNum 3 15 3 < budgetDen 3 15 3 ∧
    budgetNum 4 18 3 < budgetDen 4 18 3 ∧
    budgetNum 5 21 3 = budgetDen 5 21 3 ∧
    budgetNum 6 24 5 < budgetDen 6 24 5 := by decide

theorem quarticGrowth (H : Nat) (hH : 145 ≤ H) : 3*(H+2)^4 < 5*H^4 := by
  have h : 10*(H+2) ≤ 11*H := by omega
  have hp := Nat.pow_le_pow_left h 4
  have hq : 10000*(H+2)^4 ≤ 14641*H^4 := by simpa [Nat.mul_pow] using hp
  have hq3 := Nat.mul_le_mul_left 3 hq
  have hq4 : 10000*(3*(H+2)^4) ≤ 43923*H^4 := by
    calc
      10000*(3*(H+2)^4) = 3*(10000*(H+2)^4) := by ac_rfl
      _ ≤ 3*(14641*H^4) := hq3
      _ = 43923*H^4 := by rw [← Nat.mul_assoc]
  have hp0 : 0 < H^4 := Nat.pow_pos (by omega)
  have hs : 43923*H^4 < 50000*H^4 := Nat.mul_lt_mul_of_pos_right (by decide) hp0
  have hh : 10000*(3*(H+2)^4) < 10000*(5*H^4) := by
    calc
      _ ≤ 43923*H^4 := hq4
      _ < 50000*H^4 := hs
      _ = 10000*(5*H^4) := by rw [← Nat.mul_assoc]
  omega

-- Certify the exponential lower bound on every possible root with e>=140.
theorem exponentialThresholdAux (n : Nat) :
    1848*(2*(70+n)+5)^4*3^(70+n) < 5^(70+n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    let k := 70+n
    let H := 2*k+5
    have hH : 145 ≤ H := by dsimp [H,k]; omega
    have h := quarticGrowth H hH
    have hh := Nat.mul_lt_mul_of_pos_left h (show 0<1848 by decide)
    have hp : 0 < 3^k := Nat.pow_pos (by decide)
    have hs := Nat.mul_lt_mul_of_pos_right hh hp
    have hi : 1848*H^4*3^k < 5^k := ih
    have hi5 := Nat.mul_lt_mul_of_pos_left hi (show 0<5 by decide)
    change 1848*(2*(70+(n+1))+5)^4*3^(70+(n+1)) < 5^(70+(n+1))
    have hk : 70+(n+1) = k+1 := by dsimp [k]; omega
    rw [hk, show 2*(k+1)+5 = H+2 by dsimp [H]; omega, Nat.pow_succ, Nat.pow_succ]
    calc
      1848*(H+2)^4*(3^k*3) = (1848*(3*(H+2)^4))*3^k := by ac_rfl
      _ < (1848*(5*H^4))*3^k := hs
      _ = 5*(1848*H^4*3^k) := by ac_rfl
      _ < 5*5^k := hi5
      _ = 5^k*5 := by ac_rfl

theorem exponentialThreshold (k : Nat) (hk : 70 ≤ k) :
    1848*(2*k+5)^4*3^k < 5^k := by
  have h := exponentialThresholdAux (k-70)
  have he : 70+(k-70) = k := by omega
  rwa [he] at h

-- A rational grid point plus 12/H stays at distance >=12/H from
-- every integer for H>=144; here the difference is scaled by 6H.
theorem gridSeparation (H k : Int) (hH : 144 ≤ H) :
    H*k-72 ≤ -72 ∨ 72 ≤ H*k-72 := by
  by_cases hk : k ≤ 0
  · have h := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ H by omega) hk
    omega
  · have hk1 : 1 ≤ k := by omega
    have h := Int.mul_le_mul_of_nonneg_left hk1 (show 0 ≤ H by omega)
    omega

#print axioms fiveBudgets
#print axioms quarticGrowth
#print axioms exponentialThresholdAux
#print axioms exponentialThreshold
#print axioms gridSeparation
end DesaiTripleArithmeticAgent26
