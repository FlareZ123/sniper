import Std
namespace LargerElementaryClosure10

-- A surviving fixed form with central radical c+1 gives a cyclic dual of
-- dimension 2u+c+1 at most 3^r.
theorem rank_one_obstruction (u c : Nat) (hc : 3 <= c) : ¬ (2*u+c+1 <= 3^1) := by omega
theorem rank_one_full (u : Nat) (h : 2*u+2+1 <= 3^1) : u=0 := by omega
theorem rank_two_bound (u : Nat) (h : 2*u+2+1 <= 3^2) : u<=3 := by omega
theorem regular_equality (u : Nat) (h : u=3) : 2*u+2+1=3^2 := by omega

def points : List (Nat × Nat) := (List.range 3).flatMap (fun x => (List.range 3).map (fun y => (x,y)))
def key (v : Nat × Nat) : Nat := 3*v.1+v.2
def translate (a b k : Nat) (v : Nat × Nat) : Nat × Nat := ((v.1+k*a)%3,(v.2+k*b)%3)
def orbitRep (a b : Nat) (v : Nat × Nat) : Bool :=
  ((List.range 3).all (fun k => key v <= key (translate a b k v)))
theorem regular_three_orbits : ∀ a b : Fin 3, a.val+b.val ≠ 0 →
  (points.filter (orbitRep a.val b.val)).length=3 := by decide

theorem core_linear_two (l : Nat) : l^2+2*l+7 < (l+1)^2+8 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem core_linear_three (l : Nat) : l^2+2*l+9 < (l+2)^2+8 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem core_quadratic_three (l : Nat) : l^2+4*l+11 < (l+2)^2+8 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem core_count (n : Nat) (h : n<=4) : 3^n<=3^4 := Nat.pow_le_pow_right (by decide) h

theorem window (t : Nat) (h : 4<=t) : t^2+8 < (t+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

#print axioms rank_one_obstruction
#print axioms rank_one_full
#print axioms rank_two_bound
#print axioms regular_equality
#print axioms regular_three_orbits
#print axioms core_linear_two
#print axioms core_linear_three
#print axioms core_quadratic_three
#print axioms core_count
#print axioms window
end LargerElementaryClosure10
