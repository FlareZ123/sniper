import Std
namespace TwoFormClosure10

theorem rank_one_zero (u : Nat) : ¬ (2*u+4<=3^1) := by omega
theorem rank_two_moved (u : Nat) (h : 2*u+4<=3^2) : u<=2 := by omega
theorem near_regular (u : Nat) (h : u=2) : 2*u+4=3^2-1 := by omega

def pts : List (Nat × Nat) := (List.range 3).flatMap (fun x => (List.range 3).map (fun y => (x,y)))
def key (v : Nat × Nat) : Nat := 3*v.1+v.2
def tr (a b k : Nat) (v : Nat × Nat) : Nat × Nat := ((v.1+k*a)%3,(v.2+k*b)%3)
def rep (a b : Nat) (v : Nat × Nat) : Bool := ((List.range 3).all (fun k => key v <= key (tr a b k v)))
theorem three_orbits : ∀ a b : Fin 3, a.val+b.val ≠ 0 →
  (pts.filter (rep a.val b.val)).length=3 := by decide
theorem one_or_two_moved (u : Nat) (h : 2*u+2<=3^1) : u=0 := by omega
theorem linear_near_regular (l : Nat) : l^2+2*l+8 <= (l+2)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem quadratic_near_regular (l : Nat) : l^2+4*l+10 = (l+2)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem linear_small (l : Nat) : l^2+2*l+6 <= (l+1)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem full_rank_linear (l : Nat) : l^2+2*l+7 = (l+1)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem plane_count : (27-1)*(27-3)/((9-1)*(9-3))=13 := by decide
theorem sum_bound : 13*3^6<3^9 := by decide
theorem strict_band (t : Nat) (h : 5<=t) : t^2+9<(t+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

#print axioms rank_one_zero
#print axioms rank_two_moved
#print axioms near_regular
#print axioms three_orbits
#print axioms one_or_two_moved
#print axioms linear_near_regular
#print axioms quadratic_near_regular
#print axioms linear_small
#print axioms full_rank_linear
#print axioms plane_count
#print axioms sum_bound
#print axioms strict_band
end TwoFormClosure10
