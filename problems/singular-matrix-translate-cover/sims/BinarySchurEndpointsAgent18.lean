import Std

namespace SchurBaseAgent18

-- A codeword is a bitset of its evaluations, encoded as a natural number.
-- At most 256 evaluation points for the 2-by-4 base case.
def pts (r : Nat) : Nat := 2 ^ (2*r)
def entry (r j : Nat) : Nat :=
  (List.range (pts r)).foldl (fun m x => if x.testBit j then m ||| (1 <<< x) else m) 0

def minors (r : Nat) : List Nat :=
  ((1 <<< pts r)-1) :: (List.range (2*r)).map (entry r) ++
  ((List.range r).flatMap fun i =>
    ((List.range r).filter (i < ·)).map fun j =>
      (entry r i &&& entry r (r+j)) ^^^ (entry r j &&& entry r (r+i)))

def insertLoop (b : Array Nat) (v : Nat) : Nat → Array Nat
  | 0 => b
  | i+1 =>
    if v.testBit i then
      let a := b[i]!
      if a == 0 then b.set! i v else insertLoop b (v ^^^ a) i
    else insertLoop b v i

def insert (r : Nat) (b : Array Nat) (v : Nat) : Array Nat :=
  insertLoop b v (pts r)

def powerStep (r : Nat) (b : Array Nat) : Array Nat :=
  b.foldl (fun acc a =>
    if a == 0 then acc else (minors r).foldl (fun acc m => insert r acc (a &&& m)) acc) b

def basis (r : Nat) : Nat → Array Nat
  | 0 => insert r (Array.replicate (pts r) 0) ((1 <<< pts r)-1)
  | k+1 => powerStep r (basis r k)

def dim (r k : Nat) : Nat := ((basis r k).toList.filter (· != 0)).length

#eval (List.range 5).map (dim 4)
#eval (List.range 4).map (dim 3)

def eval2 (a b c d x y : Bool) : Bool :=
  ((a != (x && b)) != (y && c)) != (x && y && d)

theorem rowDerivative (a b c d : Bool) :
    (eval2 a b c d false false != eval2 a b c d false true) = c ∧
    (eval2 a b c d false false != eval2 a b c d true false) = b ∧
    (((eval2 a b c d false false != eval2 a b c d false true) !=
       eval2 a b c d true false) != eval2 a b c d true true) = d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem threeLeafParity (b1 b2 : Bool) :
    (((((b1 != b1) != b1) != b2) != b2) != b2) = (b1 != b2) := by
  cases b1 <;> cases b2 <;> decide

#print axioms rowDerivative
#print axioms threeLeafParity

end SchurBaseAgent18
