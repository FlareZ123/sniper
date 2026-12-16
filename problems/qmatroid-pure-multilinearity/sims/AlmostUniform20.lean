import Std

/-! Finite certificate for a binary rank-two almost uniform q-matroid
on five coordinates, representable over every extension of degree >= 6.
Polynomials are natural-number bit encodings over F_2. -/
namespace AlmostUniform20
set_option maxRecDepth 100000

def mulFuel : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => Nat.xor (if b % 2 == 1 then a else 0) (mulFuel n (a*2) (b/2))

def pmul (a b : Nat) : Nat := mulFuel 8 a b

def lin (cs : List Nat) (v : Nat) : Nat :=
  (cs.zipIdx).foldl (fun s (c,i) => if v.testBit i then Nat.xor s c else s) 0

def top (v : Nat) : Nat := lin [1,2,8,24,0] v
def bottom (v : Nat) : Nat := lin [0,0,1,2,4] v

def determinant (x y : Nat) : Nat :=
  Nat.xor (pmul (top x) (bottom y)) (pmul (top y) (bottom x))

def modFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | f+1, a, b =>
    if a == 0 || a.log2 < b.log2 then a
    else modFuel f (Nat.xor a (b <<< (a.log2-b.log2))) b

def rem (a b : Nat) : Nat := modFuel 8 a b

def pairs : List (Nat × Nat) := (List.range 32).flatMap (fun x =>
  (List.range 32).filterMap (fun y => if 0 < x && x < y then some (x,y) else none))

def checkPair (xy : Nat × Nat) : Bool :=
  let (x,y) := xy
  let d := determinant x y
  if x < 4 && y < 4 then d == 0
  else d > 0 && d < 128 && rem d 87 != 0

set_option maxHeartbeats 0 in
 theorem all_binary_determinants : pairs.all checkPair = true := by decide

-- A reducible monic polynomial of degree six has a monic factor of degree
-- at most three. The integer interval [2,16) is exactly this divisor list.
theorem irreducibility_trial_certificate : ((List.range 16).filter (fun x => x >= 2)).all
  (fun f => rem 87 f != 0) = true := by decide

theorem pair_count : pairs.length = 465 := by decide

#print axioms all_binary_determinants
#print axioms irreducibility_trial_certificate
#print axioms pair_count
end AlmostUniform20
