import Std
open Lean.Grind

namespace Rank7Deleted54

-- The exact multiplicative consequence of the six Schur identities.
-- Edge notation is compressed: a=w34,b=w45,c=w35,d=w56,e=w46,
-- f=w10,3,g=w6,10,h=w23,i=w2,10,j=w26.
theorem obstruction {K : Type} [Field K]
    (a b c d e f g h i j : K) (hi : i ≠ 0)
    (H1 : a*b = c) (H2 : b*d = e)
    (H3 : f*a*e*g = 1) (H4 : h = i*f)
    (H5 : h*c*d = -j) (H6 : j*g = i) : (2 : K) = 0 := by
  have p : h*c*d*g = i := by
    calc
      h*c*d*g = i*(f*a*(b*d)*g) := by rw [H4, ← H1]; grind
      _ = i*(f*a*e*g) := by rw [H2]
      _ = i := by rw [H3, Semiring.mul_one]
  have q : h*c*d*g = -i := by rw [H5, Ring.neg_mul, H6]
  have hh : i = -i := p.symm.trans q
  have hh' : i + i = 0 := by
    calc i+i = -i+i := congrArg (fun x => x+i) hh
         _ = 0 := Ring.neg_add_cancel _
  have hz : (2 : K)*i = 0 := by grind
  calc
    (2 : K) = ((2 : K)*i)*i⁻¹ := by
      rw [Semiring.mul_assoc, Field.mul_inv_cancel hi, Semiring.mul_one]
    _ = 0 := by rw [hz, Semiring.zero_mul]

-- Literal graph G = C_15(1,2,4,8) minus vertex 0.
def edge (x y : Nat) : Bool :=
  x > 0 && x < 15 && y > 0 && y < 15 &&
  [1,2,4,8].contains ((y + 15 - x) % 15)

def topological : List Nat → Bool
  | [] => true
  | x :: xs => xs.all (fun y => !edge y x) && topological xs

-- All walks ending at y with at most fuel internal vertices in B.
-- On an acyclic B no walk repeats an internal vertex, so seven suffice.
def walk (B : List Nat) (y : Nat) : Nat → Nat → List (List Nat)
  | 0, x => if edge x y then [[x,y]] else []
  | k+1, x =>
      (if edge x y then [[x,y]] else []) ++
      B.flatMap (fun v => if edge x v then (walk B y k v).map (fun p => x :: p) else [])

def terms (B : List Nat) (x y : Nat) : List (List Nat) :=
  (if x == y then [[x]] else []) ++ walk B y B.length x

def check (B : List Nat) (x y : Nat) (p q : List Nat) : Bool :=
  topological B && B.length == 7 && (B.eraseDups.length == 7) &&
  B.all (fun i => i > 0 && i < 15) &&
  x > 0 && x < 15 && y > 0 && y < 15 &&
  !B.contains x && !B.contains y &&
  p != q && (terms B x y).length == 2 &&
  (terms B x y).contains p && (terms B x y).contains q

theorem certificate1 : check [1,2,3,4,5,6,7] 10 13 [10,3,4,5,13] [10,3,5,13] = true := by decide
theorem certificate2 : check [1,2,3,4,5,6,7] 11 10 [11,4,5,6,10] [11,4,6,10] = true := by decide
theorem certificate3 : check [13,1,2,3,4,6,7] 10 10 [10] [10,3,4,6,10] = true := by decide
theorem certificate4 : check [1,2,10,3,7,11,4] 13 9 [13,2,3,7,9] [13,2,10,3,7,9] = true := by decide
theorem certificate5 : check [1,2,3,5,6,7,11] 9 14 [9,2,3,5,6,14] [9,2,6,14] = true := by decide
theorem certificate6 : check [13,1,2,6,10,3,7] 14 12 [14,1,2,6,10,12] [14,1,2,10,12] = true := by decide

#print axioms obstruction
#print axioms certificate1
#print axioms certificate2
#print axioms certificate3
#print axioms certificate4
#print axioms certificate5
#print axioms certificate6
end Rank7Deleted54
