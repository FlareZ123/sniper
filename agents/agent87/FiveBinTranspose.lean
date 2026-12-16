import Std.Tactic.Omega

/-- The layer contribution in the balanced five-bin estimate:
    F(r)-1 = floor((r+1)^2/4). -/
def layerCost (r : Nat) : Nat := ((r + 1) / 2) * ((r + 2) / 2)

/-- The discrete first difference of the layer cost. -/
def layerSlope (r : Nat) : Nat := layerCost (r + 1) - layerCost r

/-- Exact first-difference formula: the slopes are 1,1,2,2,3,3,... -/
theorem layerCost_succ (r : Nat) :
    layerCost (r + 1) = layerCost r + (r + 2) / 2 := by
  unfold layerCost
  have hdiv : (r + 3) / 2 = (r + 1) / 2 + 1 := by omega
  rw [hdiv, Nat.mul_add, Nat.mul_comm ((r + 2) / 2) ((r + 1) / 2)]

theorem layerSlope_formula (r : Nat) :
    layerSlope r = (r + 2) / 2 := by
  unfold layerSlope
  rw [layerCost_succ]
  omega

/-- The layer cost is discretely convex. -/
theorem layerSlope_monotone (a b : Nat) (h : a <= b) :
    layerSlope a <= layerSlope b := by
  rw [layerSlope_formula, layerSlope_formula]
  omega

/-- A balancing transfer from a layer strictly above 2n to one strictly
    below 2n saves at least one unit of total layer cost. -/
theorem five_bin_transfer (n a b : Nat) (ha : 2*n < a) (hb : b < 2*n) :
    layerCost (a - 1) + layerCost (b + 1) + 1
      <= layerCost a + layerCost b := by
  have hA := layerCost_succ (a - 1)
  have hB := layerCost_succ b
  have hAeq : a - 1 + 1 = a := by omega
  rw [hAeq] at hA
  have hhigh : n + 1 <= (a + 1) / 2 := by omega
  have hlow : (b + 2) / 2 <= n := by omega
  omega

/-- In particular, the two neighboring layers around the even mean
    have a strict second difference of exactly one. -/
theorem five_bin_strict_second_difference (n : Nat) (hn : 0 < n) :
    layerCost (2*n+1) + layerCost (2*n-1)
      = 2*layerCost (2*n) + 1 := by
  have hA := layerCost_succ (2*n)
  have hB := layerCost_succ (2*n-1)
  have hB' : 2*n-1+1 = 2*n := by omega
  rw [hB'] at hB
  omega
