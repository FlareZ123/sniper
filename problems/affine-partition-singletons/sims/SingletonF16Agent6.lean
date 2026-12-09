import Std

namespace SingletonF16Agent6
/- GF(16) = GF(2)[a]/(a^4+a+1). The polynomial is irreducible:
   no F2 root and its remainder modulo X^2+X+1 is 1. -/
def els := List.range 16
def xtime (a : Nat) : Nat := (2*a)%16 ^^^ (if a >= 8 then 3 else 0)
def mul16 (a b : Nat) : Nat :=
  (if b%2 == 1 then a else 0) ^^^
  (if b/2%2 == 1 then xtime a else 0) ^^^
  (if b/4%2 == 1 then xtime (xtime a) else 0) ^^^
  (if b/8%2 == 1 then xtime (xtime (xtime a)) else 0)
def A := [0,1,10,11]
def f (y : Nat) : Nat := if y == 1 then 4 else if y == 10 then 14 else if y == 11 then 10 else 0
def g (y : Nat) : Nat := if y == 1 then 9 else if y == 10 then 1 else if y == 11 then 8 else 0
def ell (x : Nat) : Nat := x/2%2
-- Quotient coordinate after subtracting t times the first coordinate.
def P (z y t : Nat) : Nat := y ^^^ mul16 t (g y ^^^ z) ^^^ mul16 (mul16 t t) (f y ^^^ z)
def pairs : List (Nat × Nat) := ([0,1].flatMap fun z => A.map fun y => (z,y)).filter (· != (0,0))
def roots (zy : Nat × Nat) : List Nat := els.filter fun t => P zy.1 zy.2 t == 0

def bad := [3,11,15]
def noCollision : Bool := pairs.all fun zy => (roots zy).all fun t =>
  ell (mul16 t (zy.1 ^^^ f zy.2)) != zy.1

def rootSets := pairs.map roots
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem concrete_linear_data : (A.all fun a => A.all fun b => A.contains (a ^^^ b) && f (a ^^^ b) == f a ^^^ f b && g (a ^^^ b) == g a ^^^ g b) = true := by decide
#print axioms concrete_linear_data

theorem concrete_no_collision : noCollision = true := by decide
#print axioms concrete_no_collision

theorem concrete_root_profile : rootSets.flatten.Nodup ∧ rootSets.flatten.length = 13 ∧ (els.filter fun t => !rootSets.flatten.contains t) = bad := by decide
#print axioms concrete_root_profile

theorem concrete_inverses : (els.all fun a => a == 0 || els.any fun b => mul16 a b == 1) = true := by decide
#print axioms concrete_inverses
end SingletonF16Agent6
