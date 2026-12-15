import Std

namespace IndependentShore

theorem distance_lower (u v a D : Nat)
    (h : a ≤ max u v) (hu : u ≤ v + D) (hv : v ≤ u + D) :
    2*a ≤ u + v + D := by
  rcases Nat.le_total u v with hle | hle
  · rw [Nat.max_eq_right hle] at h
    omega
  · rw [Nat.max_eq_left hle] at h
    omega

theorem cluster_transitive (N K x y z : Nat)
    (hx : N + K < 2*x) (hy : N + K < 2*y) (hz : x + y ≤ N + z) :
    K < z := by omega

theorem small_role_excluded (N a inter outside : Nat)
    (h : N < inter + a) (hp : inter + outside = N) : outside < a := by omega

def dot (d x y : Nat) : Nat :=
  ((List.range d).filter fun i => x.testBit i && y.testBit i).length % 2

def countDir (d x y : Nat) : Nat :=
  ((List.range (2^d)).filter fun z => dot d x z == 0 && dot d y z == 1).length

def countZero (d x : Nat) : Nat :=
  ((List.range (2^d)).filter fun z => z != 0 && dot d x z == 0).length

def nonzeroRange (d : Nat) : List Nat := (List.range (2^d)).filter (· != 0)

def checkIncidence (d : Nat) : Bool :=
  (nonzeroRange d).all fun x =>
    (countZero d x == 2^(d-1)-1) &&
    (nonzeroRange d).all fun y =>
      x == y || countDir d x y == 2^(d-2)

example : checkIncidence 3 = true := by decide
example : checkIncidence 4 = true := by decide

#print axioms distance_lower
#print axioms cluster_transitive
#print axioms small_role_excluded
end IndependentShore
