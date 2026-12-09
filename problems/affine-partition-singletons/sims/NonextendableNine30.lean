import Std

/- The exact A83 36-transversal witness over F9 = F3[i], i^2=-1.
   Encoding a+bi as a+3*b, (x,y,t) as x+9*y+81*t. -/
namespace NonextendableNine30

def add (a b : Nat) : Nat := (a%3+b%3)%3 + 3*((a/3+b/3)%3)
def neg (a : Nat) : Nat := (3-a%3)%3 + 3*((3-a/3)%3)
def sub (a b : Nat) : Nat := add a (neg b)
def mul (a b : Nat) : Nat :=
  (a%3*(b%3)+9-a/3*(b/3))%3 + 3*((a%3*(b/3)+a/3*(b%3))%3)

def endpoints : List (Nat × Nat × Nat × Nat) :=
  [(0,1,5,0),(0,2,1,4),(0,4,4,6),(0,5,7,1),(0,6,0,0),(0,7,2,6),
   (0,8,8,6),(1,6,0,7),(2,2,1,3),(2,5,7,0),(2,6,0,8),(2,8,4,1)]
def fixed : List Nat := endpoints.flatMap (fun (x,y,X,Y) => (List.range 3).flatMap (fun k =>
  let x0 := add x (3*k)
  let y1 := add Y (3*k)
  (List.range 9).map (fun t => add x0 (mul t (sub X x0)) + 9*add y (mul t (sub y1 y)) + 81*t)))

def through84 (u v : Nat) : List Nat := (List.range 9).map (fun t =>
  add 3 (mul (sub t 1) u) + 9*mul (sub t 1) v + 81*t)

set_option maxRecDepth 10000 in
theorem fixed_length : fixed.length = 324 := by decide
theorem free84 : !(fixed.contains 84) = true := by decide

def hits (u v : Nat) : Bool := (through84 u v).any (fun pt => fixed.contains pt)
def allHit : Bool := (List.range 9).all (fun u => (List.range 9).all (fun v => hits u v))
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem no_completion_line : allHit = true := by decide

end NonextendableNine30

#print axioms NonextendableNine30.fixed_length
#print axioms NonextendableNine30.free84
#print axioms NonextendableNine30.no_completion_line
