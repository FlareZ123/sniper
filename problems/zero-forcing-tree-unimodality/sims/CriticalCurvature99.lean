import Std.Tactic
set_option warningAsError true

-- Division-free form of the completed-square estimate.
theorem criticalSquare (a b m c : Int) :
    a*a*(m-c)*(m-c) - 4*(b-a)*(a*m*c-b*c*c) =
      (a*m-(2*b-a)*c)*(a*m-(2*b-a)*c) := by
  grind

theorem criticalBound (a b m c : Int) :
    4*(b-a)*(a*m*c-b*c*c) ≤ a*a*(m-c)*(m-c) := by
  have h := criticalSquare a b m c
  have hs : 0 ≤ (a*m-(2*b-a)*c)*(a*m-(2*b-a)*c) := by
    simpa [Int.pow_succ, Int.pow_zero] using Int.sq_nonneg (a*m-(2*b-a)*c)
  omega

-- At the even threshold n = L(L+1)-4, the binomial slack is nonnegative.
theorem evenThresholdIdentity (l m : Int)
    (hm : 2*m = l*(l+1)-4) :
    2*(4*(2*m+1)*(m-(2*l-3)) - (2*l-3)*(2*l-3)*m) =
      (3*l-4)*(l-3) := by
  have h1 : 8*(m-(2*l-3)) = (2*l-3)*(2*l-3)-1 := by grind
  have h2 : 2*(4*(2*m+1)*(m-(2*l-3)) - (2*l-3)*(2*l-3)*m) = 2*(3*m-4*(2*l-3)) := by grind
  rw [h2]
  grind

theorem oddThresholdIdentity (l m : Int) :
    8*(m-(2*l-3)) - (2*l-3)*(2*l-3) =
      4*(2*m-l*(l+1)+2)+7 := by grind

theorem criticalBoundThreshold (a b n : Nat)
    (h1 : a*a ≤ 8*(b-a)) (h2 : n-b ≤ b) (h3 : 2*b ≤ n+1) :
    a*a*(n-b) ≤ 4*(n+1)*(b-a) := by
  calc
    a*a*(n-b) ≤ 8*(b-a)*(n-b) := Nat.mul_le_mul_right _ h1
    _ ≤ 8*(b-a)*b := Nat.mul_le_mul_left _ h2
    _ = 4*(2*b)*(b-a) := by grind
    _ ≤ 4*(n+1)*(b-a) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h3)

#print axioms criticalSquare
#print axioms criticalBound
#print axioms evenThresholdIdentity
#print axioms oddThresholdIdentity
#print axioms criticalBoundThreshold
