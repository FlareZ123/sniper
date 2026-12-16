import Std

namespace ThirdExponent40

def base : List (Int × Int × Int) :=
  [(-4,0,-4),(-3,1,-3),(-2,-1,-2),(-1,3,-1),(0,4,0),
   (1,-2,8),(2,-3,2),(3,2,6),(4,-4,4)]

def target : List Int := [-4,-3,-2,-1,0,2,4,6,8]

def digits : List Int := [-4,-3,-2,-1,0,1,2,3,4]

theorem base_t : base.map Prod.fst = digits := by decide

theorem base_y : digits.all (fun d => (base.map fun e => e.2.1).count d == 1) = true := by decide

theorem base_sum : target.all (fun d => (base.map fun e => e.2.1 + e.2.2).count d == 1) = true := by decide

theorem base_reflection : base.all (fun e => e.2.2 == e.1 || e.2.2 == 9 - e.1) = true := by decide

theorem base_neg_lower : base.all (fun e => decide (e.2.1 + e.2.2 ≥ 0) || e.2.2 == e.1) = true := by decide

theorem base_zero_endpoint : base.filter (fun e => e.2.1 + e.2.2 == 0) = [(4,-4,4)] := by decide

-- A reflected coarse x cell still reflects exactly after fine expansion.
theorem lift_reflection (q a b u x : Int)
    (hu : u = a ∨ u = 9-a)
    (hx : (u = a → x = b) ∧ (u = 9-a → x = -b)) :
    q*u+x = q*a+b ∨ q*u+x = 9*q-(q*a+b) := by
  rcases hu with h|h
  · left; rw [h, hx.1 h]
  · right; rw [h, hx.2 h]; simp [Int.mul_add, Int.mul_sub, Int.mul_neg, Int.neg_mul, Int.mul_comm] <;> omega

-- At the special zero-sum base row, the fine reflection chooses the adjacent cell.
theorem lift_zero (q b x : Int) (hx : x = b ∨ x = q-b) :
    4*q+x = 4*q+b ∨ 4*q+x = 9*q-(4*q+b) := by
  rcases hx with h|h <;> omega

-- Adjacent boundary blocks are repaired by reflection, preserving both sums.
theorem boundary_sums (q m x y : Int) :
    (-q+x)+(q*(-m+1)+y)+(q*m-(x+y)) = 0 ∧
    (-x)+(q*m-y)+(-q*m+(x+y)) = 0 := by
  constructor <;> simp [Int.mul_add, Int.mul_sub, Int.mul_neg, Int.neg_mul, Int.mul_comm] <;> omega

-- Three cyclically aligned coarse rows, parallel fine slopes.
theorem aligned_sums (q a b c t u v : Int) (hc : a+b+c=0) (ht : t+u+v=0) :
    (q*a+t)+(q*b+u)+(q*c+v)=0 ∧
    (q*b+t)+(q*c+u)+(q*a+v)=0 ∧
    (q*c-2*t)+(q*a-2*u)+(q*b-2*v)=0 := by
  rw [show c = -a-b by omega, show v = -t-u by omega]
  constructor
  · simp [Int.mul_add, Int.mul_sub, Int.mul_neg, Int.neg_mul, Int.mul_comm] <;> omega
  · constructor <;> simp [Int.mul_add, Int.mul_sub, Int.mul_neg, Int.neg_mul, Int.mul_comm] <;> omega

#print axioms base_t
#print axioms base_y
#print axioms base_sum
#print axioms base_reflection
#print axioms base_neg_lower
#print axioms base_zero_endpoint
#print axioms lift_reflection
#print axioms lift_zero
#print axioms boundary_sums
#print axioms aligned_sums

end ThirdExponent40
