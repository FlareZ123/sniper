import Std

/-! Exact arithmetic certificate for the genuine wrapping 2-cycle in GF(2^21).
The accompanying manuscript proves the field/cube interpretation; here the
binary polynomial arithmetic, Rabin residues and incidence matrix are reduced
by Lean's kernel (decide, not native_decide). -/
namespace YoshiaraCycle

def modulus : Nat := 2097157 -- X^21 + X^2 + 1

def gfMulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | fuel+1, a, b, acc =>
    let next := Nat.shiftLeft a 1
    let aa := if Nat.testBit next 21 then Nat.xor next modulus else next
    let cc := if Nat.testBit b 0 then Nat.xor acc a else acc
    gfMulAux fuel aa (Nat.shiftRight b 1) cc

def gfMul (a b : Nat) : Nat := gfMulAux 21 a b 0

def gfPowAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | fuel+1, a, b, acc =>
    let cc := if Nat.testBit b 0 then gfMul acc a else acc
    gfPowAux fuel (gfMul a a) (Nat.shiftRight b 1) cc

def gfPow (a b : Nat) : Nat := gfPowAux 21 a b 1

def polyRemAux : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | fuel+1, a, b =>
    if a = 0 || Nat.log2 a < Nat.log2 b then a
    else polyRemAux fuel (Nat.xor a (Nat.shiftLeft b (Nat.log2 a - Nat.log2 b))) b

def polyGcdAux : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | fuel+1, a, b =>
    if b = 0 then a else polyGcdAux fuel b (polyRemAux 22 a b)

def polyGcd (a b : Nat) : Nat := polyGcdAux 22 a b

def sqIter : Nat → Nat → Nat
  | 0, a => a
  | n+1, a => sqIter n (gfMul a a)

def f (x : Nat) : Nat := gfPow x 85

def g (x : Nat) : Nat := Nat.xor 1 (gfPow (Nat.xor 1 (f x)) 1825755)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rabin_certificate :
  sqIter 21 2 = 2 ∧
  polyGcd modulus (Nat.xor (sqIter 7 2) 2) = 1 ∧
  polyGcd modulus (Nat.xor (sqIter 3 2) 2) = 1 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem explicit_cycle :
  (85 * 1825755) % 2097151 = 1 ∧
  g 17228 = 1610609 ∧ g 1610609 = 17228 ∧
  17228 ≠ 1610609 ∧ gfPow 17228 8 ≠ 17228 := by decide

def B (x t : Nat) : Nat :=
  Nat.xor (gfMul (gfPow x 4) t) (gfMul (gfPow t 256) x)

def points : List (Nat × Nat) := [(0,0),(1,0),(829224,0),(1682220,1046233)]
def blocks : List (Nat × Nat) := [(0,0),(1,0),(17228,0),(1610608,410496)]
def incidence (p b : Nat × Nat) : Bool := Nat.xor p.2 b.2 == B p.1 b.1

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem induced_cube_certificate :
  points.Nodup ∧ blocks.Nodup ∧
  points.map (fun p => blocks.map (incidence p)) =
  [[true,true,true,false],[true,true,false,true],
   [true,false,true,true],[false,true,true,true]] := by decide

#print axioms rabin_certificate
#print axioms explicit_cycle
#print axioms induced_cube_certificate
end YoshiaraCycle
