import Std

def fanArea0 (n x y : Nat) : Nat := (n - x - y)^2
def fanArea1 (n x y : Nat) : Nat := (n - y)^2 - x^2
def fanArea5 (n x y : Nat) : Nat := (n - x)^2 - y^2

/-- In the fundamental chamber x,y >= 0 and x+y <= n,
    the first fan sector has area at most n^2. -/
theorem fanArea0_le (n x y : Nat) (hxy : x + y <= n) :
    fanArea0 n x y <= n^2 := by
  have h : n - x - y <= n := by omega
  unfold fanArea0
  exact Nat.mul_le_mul h h

/-- The second fan sector has area at most n^2. -/
theorem fanArea1_le (n x y : Nat) (hy : y <= n) :
    fanArea1 n x y <= n^2 := by
  have h : n - y <= n := by omega
  unfold fanArea1
  exact le_trans (Nat.sub_le _ _) (Nat.mul_le_mul h h)

/-- The sixth fan sector has area at most n^2. -/
theorem fanArea5_le (n x y : Nat) (hx : x <= n) :
    fanArea5 n x y <= n^2 := by
  have h : n - x <= n := by omega
  unfold fanArea5
  exact le_trans (Nat.sub_le _ _) (Nat.mul_le_mul h h)

#print axioms fanArea0_le
#print axioms fanArea1_le
#print axioms fanArea5_le
