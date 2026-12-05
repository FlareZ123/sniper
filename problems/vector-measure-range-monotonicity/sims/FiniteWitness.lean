import Std

namespace MassRange
abbrev Vec := Int × Int × Int

def add (u v : Vec) : Vec :=
  (u.1 + v.1, u.2.1 + v.2.1, u.2.2 + v.2.2)

def sums : List Vec → List Vec
  | [] => [(0, 0, 0)]
  | v :: vs => sums vs ++ (sums vs).map (add v)

def larger (x y z : Vec) : List Vec := [x,y,z,add (add x y) z]
def smaller (x y z : Vec) : List Vec := [add x y,add x z,add y z]

def x : Vec := (1,1,-1)
def y : Vec := (1,-1,1)
def z : Vec := (-1,1,1)

theorem finite_inclusion : (sums (smaller x y z)).all
    (fun v => (sums (larger x y z)).contains v) = true := by decide

theorem raw_proper : (sums (smaller x y z)).contains x = false := by decide

theorem l4_strict_arithmetic : 4^4 * 3 < (6 : Nat)^4 := by decide

def e1 : Vec := (1,0,0)
def e2 : Vec := (0,1,0)
def e3 : Vec := (0,0,1)

theorem equality_inclusion : (sums (smaller e1 e2 e3)).all
    (fun v => (sums (larger e1 e2 e3)).contains v) = true := by decide

theorem equality_raw_proper : (sums (smaller e1 e2 e3)).contains e1 = false := by decide

#print axioms finite_inclusion
#print axioms raw_proper
#print axioms l4_strict_arithmetic
#print axioms equality_inclusion
#print axioms equality_raw_proper
end MassRange
