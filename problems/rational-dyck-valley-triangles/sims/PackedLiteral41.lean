import Std

namespace PackedLiteral41

/-- The gap word is a list of positive pairs of minimum 1. Its partial sums
    must satisfy A*x <= B*y. Mark every gap different from (1,1).
    This encodes the literal facet count by base-2^bits digits, not by the
    exponential formula. The y and mark strides are padded so no sum of two
    allowed positions wraps to another coordinate. -/
def idx (A m x y k : Nat) : Nat := (x*(2*A+1)+y)*(m+2)+k

def dig (A m bits x y k : Nat) : Nat := Nat.shiftLeft 1 (bits * idx A m x y k)

def gap (A B m bits : Nat) : Nat :=
  ((List.range A).map (fun y => dig A m bits 1 (y+1) (if y=0 then 0 else 1))).sum +
  ((List.range (B-1)).map (fun x => dig A m bits (x+2) 1 1)).sum

def mask (A B m bits : Nat) : Nat :=
  (Nat.shiftLeft 1 bits-1) *
    ((List.range (B+1)).map (fun x =>
      ((List.range (A+1)).map (fun y =>
        if A*x <= B*y then ((List.range (m+1)).map (fun k => dig A m bits x y k)).sum
        else 0)).sum)).sum

def walk (G M : Nat) : Nat → Nat
  | 0 => 1
  | l+1 => Nat.land (walk G M l * G) M

def row (A B m bits : Nat) : List Nat :=
  let W := walk (gap A B m bits) (mask A B m bits) m
  (List.range (m+1)).map (fun k => Nat.land (Nat.shiftRight W (bits * idx A m B A k)) (Nat.shiftLeft 1 bits-1))

-- There are at most (A+B)^m unrestricted gap words. This strictly fits in
-- the digit size, so neither the convolution nor any mask step can carry.
theorem no_carry_12_21 : (12+21)^9 < (2:Nat)^64 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem literal_new_band : row 12 21 9 64 = [0,0,8,368,5072,29153,77007,94272,49734,8716] := by decide

/-- Independent literal recursion, for a small instance, to cross-check the
    packed interpretation without using the exponential formula. -/
def count (A B : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, x, y, k => if x=0 ∧ y=0 ∧ k=0 then 1 else 0
  | l+1, x, y, k =>
    if x=0 ∨ y=0 ∨ A*x > B*y then 0 else
      count A B l (x-1) (y-1) k +
      (if k=0 then 0 else
        ((List.range (x-1)).map (fun u => count A B l u (y-1) (k-1))).sum +
        ((List.range (y-1)).map (fun w => count A B l (x-1) w (k-1))).sum)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_cross : row 5 8 4 32 = (List.range 5).map (fun k => count 5 8 4 8 5 k) := by decide

-- Homogeneous evaluation q^d P(p/q), coefficients in ascending order.
def eval (p q : Int) (cs : List Int) : Int :=
  ((cs.zipIdx).map (fun (c,i) => c*p^i*q^(cs.length-1-i))).sum

def signs (cs : List Int) (ws : List (Int × Int)) : Bool :=
  ws.length == cs.length && ws.head? == some (0,1) &&
    (ws.zipIdx).all (fun (pq,i) => pq.2>0 && ((-1:Int)^i)*eval pq.1 pq.2 cs>0) &&
    (ws.zip ws.tail).all (fun (p,q) => p.1*q.2>q.1*p.2)

theorem signs_new_band : signs [8,368,5072,29153,77007,94272,49734,8716]
    [(0,1),(-1,9),(-13,80),(-7,24),(-1,2),(-1,1),(-2,1),(-4,1)] = true := by decide

end PackedLiteral41

#print axioms PackedLiteral41.no_carry_12_21
#print axioms PackedLiteral41.literal_new_band
#print axioms PackedLiteral41.small_cross
#print axioms PackedLiteral41.signs_new_band
