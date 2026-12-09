import Std

namespace TransversalProjection64

-- Write q=4*m and a=m+x, with 0<=x<=2*m.
theorem repeated_ordinary_bound (m x : Nat) (hx : x ≤ 2*m) :
    3*m*m ≤ (m+x)*(3*m-x) := by
  have h1 : m ≤ 3*m-x := by omega
  have h2 := Nat.mul_le_mul_left x h1
  rw [Nat.mul_comm x m] at h2
  have e : 3*m-x+x = 3*m := by omega
  have h3 : m*(3*m-x)+m*x = 3*m*m := by
    rw [← Nat.mul_add,e,Nat.mul_comm m (3*m)]
  rw [Nat.add_mul]
  omega
#print axioms repeated_ordinary_bound

-- Binary exceptional-direction losses at a<=q/2 and a>=q/2.
theorem fibre_bound (m x : Nat) (hx : x ≤ m) :
    2*m*m ≤ (m+x)*(2*m-x) := by
  have h1 : m ≤ 2*m-x := by omega
  have h2 := Nat.mul_le_mul_left x h1
  rw [Nat.mul_comm x m] at h2
  have e : 2*m-x+x = 2*m := by omega
  have h3 : m*(2*m-x)+m*x = 2*m*m := by
    rw [← Nat.mul_add,e,Nat.mul_comm m (2*m)]
  rw [Nat.add_mul]
  omega
#print axioms fibre_bound

end TransversalProjection64
