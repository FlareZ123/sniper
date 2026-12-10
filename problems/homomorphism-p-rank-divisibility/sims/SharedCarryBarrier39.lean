import Lean

namespace SharedCarryBarrier39

-- At a zero coefficient, the next active count can only increase.
theorem monotone_count (a a' b : Nat) (h : a'=a+b) : a<=a' := by omega
theorem plateau (a b : Nat) (ha : 1<=a) (h : a+b=1) : a=1 ∧ b=0 := by omega

-- A nonzero homogeneous line gives p-1 solutions; this cannot be absorbed
-- once the affine count is at most p-1 and the previous count is positive.
theorem homogeneous_obstruction (p a a' b : Nat) (_hp : 1<=p)
    (ha : 1<=a) (ha' : a'<=p-1) (hb : b=p-1) (h : a'=a+b) : False := by omega

-- Deficit >=2 pays for the maximum possible binary carry budget.
theorem rank_deficit_two (p d k : Nat) (hp : 3<=p) (hk : k+2<=d) :
    p*(k+1) <= (p-1)*d+k := by
  have h := Nat.mul_le_mul_left (p-1) hk
  rw [Nat.mul_add] at h
  have he : p*k = (p-1)*k+k := by
    have hh : p=(p-1)+1 := by omega
    calc
      p*k = ((p-1)+1)*k := congrArg (fun x => x*k) hh
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  rw [Nat.mul_add, Nat.mul_one, he]
  omega

-- The ternary defect-one block cannot beat the benchmark at 3/4 of 2^d.
theorem ternary_budget (d : Nat) (hd : 2<=d) :
    (3*2^(d-2))^3 < 2^(3*d-1) := by
  have h : 3*d-1 = 3*(d-2)+5 := by omega
  rw [h, Nat.pow_add, Nat.mul_pow, ← Nat.pow_mul]
  have he : (d-2)*3 = 3*(d-2) := Nat.mul_comm _ _
  rw [he]
  simp only [show (3:Nat)^3=27 by decide, show (2:Nat)^5=32 by decide]
  have hp : 0 < 2^(3*(d-2)) := Nat.pow_pos (by decide)
  omega

-- Output zero on a pair leaves at most the weight of the third vertex.
theorem zero_pair (K h x y z : Nat) (hK : K<=x+y+z) (hh : x+y<h) : K-h<z+1 := by omega

-- Output zero on one vertex forces a loss of at least twice its weight.
theorem zero_vertex (K h x y z : Nat) (hK : K<=x+y+z) (hh : 2*x<=h) : K-h<=y+z := by omega

#print axioms monotone_count
#print axioms plateau
#print axioms homogeneous_obstruction
#print axioms rank_deficit_two
#print axioms ternary_budget
#print axioms zero_pair
#print axioms zero_vertex
end SharedCarryBarrier39
