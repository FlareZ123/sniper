import Lean

/-! Finite integer core for cyclic sign-code sextic moment lifts (Agent35).
The analytic outer-polytope argument is in the accompanying manuscript. -/
namespace CyclicSign6Agent35
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def dot (a b : List Int) : Int := ((a.zip b).map fun (x,y) => x*y).sum

def eval (e : List Nat) (y : List Int) : Int := ((e.zip y).map fun (k,z) => z^k).prod

def orbit (e : List Nat) : List (List Nat) := ((List.range 6).map fun i => e.drop i ++ e.take i).eraseDups

def evalOrbit (e : List Nat) (y : List Int) : Int := ((orbit e).map fun u => eval u y).sum

def reps : List (List Nat) :=
  [[0, 0, 0, 0, 0, 6], [0, 0, 0, 0, 2, 4], [0, 0, 0, 0, 4, 2], [0, 0, 0, 2, 0, 4], [0, 0, 0, 2, 2, 2], [0, 0, 0, 4, 0, 2], [0, 0, 2, 0, 0, 4], [0, 0, 2, 0, 2, 2], [0, 0, 2, 2, 0, 2], [0, 1, 1, 0, 1, 3], [0, 1, 1, 0, 3, 1], [0, 1, 1, 2, 1, 1], [0, 2, 0, 2, 0, 2]]

def mat : List (List Int) :=
  [[180, 0, 0, 0, 0], [12, 72, 0, 0, 0], [12, 72, 0, 0, 0], [12, 0, 72, 0, 0], [0, 24, 12, 0, 0], [12, 0, 72, 0, 0], [12, 0, 0, 72, 0], [0, 12, 12, 12, 0], [0, 12, 12, 12, 0], [0, 0, 0, 0, 36], [0, 0, 0, 0, 36], [0, 0, 0, 0, 12], [0, 0, 12, 0, 0]]

def check (q : List Int) (atoms : List (Int × List Int)) : Bool :=
  let vals := reps.map fun e => (atoms.map fun (w,y) => w * evalOrbit e y).sum
  vals == mat.map (fun row => dot row q)

theorem vertex_0 : check [1, 0, 0, 0, 0] [(120, [(-1), 0, 0, 0, 0, 0]), (6, [(-1), 0, 0, (-1), 0, 0]), (12, [(-1), 0, (-1), 0, 0, 0]), (12, [(-1), (-1), 0, 0, 0, 0])] = true := by decide
theorem vertex_1 : check [1, 0, 0, 1, 0] [(96, [(-1), 0, 0, 0, 0, 0]), (30, [(-1), 0, 0, (-1), 0, 0]), (3, [(-1), (-1), 0, (-1), 1, 0]), (3, [(-1), (-1), 0, (-1), (-1), 0])] = true := by decide
theorem vertex_2 : check [2, 0, 2, 0, 0] [(96, [(-1), 0, 0, 0, 0, 0]), (96, [(-1), 0, (-1), 0, 0, 0]), (16, [(-1), 0, (-1), 0, (-1), 0]), (3, [(-1), (-1), (-1), (-1), (-1), 1]), (1, [(-1), (-1), (-1), (-1), (-1), (-1)])] = true := by decide
theorem vertex_3 : check [2, 1, 0, 0, 0] [(192, [(-1), 0, 0, 0, 0, 0]), (60, [(-1), (-1), 0, 0, 0, 0]), (12, [(-1), (-1), (-1), (-1), 0, 0])] = true := by decide
theorem vertex_4 : check [2, 1, 1, 2, (-1)] [(36, [(-1), 0, 0, 0, 0, 0]), (48, [(-1), 0, 0, (-1), 0, 0]), (36, [(-1), 0, (-1), 0, 0, 0]), (36, [(-1), (-1), 0, 0, 0, 0]), (6, [(-1), (-1), 0, (-1), 1, 0]), (12, [(-1), (-1), (-1), (-1), 0, 1])] = true := by decide
theorem vertex_5 : check [8, 6, 2, 0, 0] [(144, [(-1), 0, 0, 0, 0, 0]), (186, [(-1), (-1), 0, 0, 0, 0]), (60, [(-1), (-1), (-1), 0, 0, 0]), (2, [(-1), (-1), (-1), (-1), 0, 0]), (9, [(-1), (-1), (-1), (-1), (-1), 1]), (3, [(-1), (-1), (-1), (-1), (-1), (-1)]), (3, [(-2), (-1), 0, 0, (-1), 0]), (3, [(-2), 0, (-1), 0, 0, (-1)]), (2, [(-2), (-1), (-1), 0, 0, (-1)]), (2, [(-2), (-1), 0, 0, (-1), (-1)])] = true := by decide
theorem vertex_6 : check [10, 10, 10, 10, (-5)] [(84, [(-1), 0, 0, 0, 0, 0]), (24, [(-1), 0, 0, (-1), 0, 0]), (48, [(-1), 0, (-1), 0, (-1), 0]), (96, [(-1), (-1), 0, (-1), 0, 0]), (96, [(-1), (-1), 0, 0, (-1), 0]), (144, [(-1), (-1), (-1), 0, 0, 0]), (30, [(-1), (-1), 0, (-1), 1, 0]), (12, [(-1), (-1), (-1), 0, (-1), 0]), (12, [(-1), (-1), (-1), (-1), 0, 0]), (60, [(-1), (-1), (-1), (-1), 0, 1])] = true := by decide
theorem vertex_7 : check [1, 1, 1, 1, 1] [(12, [(-1), 0, 0, (-1), 0, 0]), (8, [(-1), 0, (-1), 0, (-1), 0]), (24, [(-1), (-1), (-1), 0, 0, 0]), (12, [(-1), (-1), 0, (-1), (-1), 0]), (2, [(-1), (-1), (-1), (-1), (-1), (-1)])] = true := by decide

#print axioms vertex_0
#print axioms vertex_1
#print axioms vertex_2
#print axioms vertex_3
#print axioms vertex_4
#print axioms vertex_5
#print axioms vertex_6
#print axioms vertex_7
end CyclicSign6Agent35
