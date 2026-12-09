import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace AU10Cyclic40

-- Polynomial-basis GF(32), modulus X^5+X^2+1.
def step (a : Nat) : Nat :=
  let b := a <<< 1
  if b.testBit 5 then b ^^^ 37 else b

def mul (a b : Nat) : Nat :=
  (List.range 5).foldl (fun (z,p) i =>
    (if b.testBit i then z ^^^ p else z, step p)) (0,a) |>.1

def frob (a : Nat) : Nat → Nat
  | 0 => a
  | k+1 => let x := frob a k; mul x x

def inv (a : Nat) : Nat :=
  ((List.range 32).find? (fun x => mul a x == 1)).getD 0

def trace (a : Nat) : Nat := (List.range 5).foldl (fun s i => s ^^^ frob a i) 0

def mob (a : Nat) : List Nat :=
  [a, a ^^^ 1, inv a, inv a ^^^ 1, inv (a ^^^ 1), inv (a ^^^ 1) ^^^ 1]

def alphaOrbit := (List.range 5).flatMap (fun i => mob (frob 2 i))

theorem fieldInverses : (List.range 31).all (fun i => mul (i+1) (inv (i+1)) == 1) = true := by decide

theorem degreeFiveOrbit : (List.range 30).all (fun i => alphaOrbit.contains (i+2)) = true := by decide

def l2 (beta x : Nat) : Nat :=
  [1,2,3,4].foldl (fun s i =>
    let delta := inv (frob 2 i ^^^ 2)
    let c := mul (frob beta i ^^^ beta) (mul delta delta)
    s ^^^ mul c (frob x i)) 0

theorem traceFormula : (List.range 32).all (fun x =>
    l2 16 x == (mul 4 (trace x) ^^^ trace (mul 4 x))) = true := by decide

theorem traceKernel : (List.range 32).all (fun x =>
    (l2 16 x == 0) == ((trace x == 0) && (trace (mul 4 x) == 0))) = true := by decide

def span : List Nat → List Nat
  | [] => [0]
  | v :: vs => let t := span vs; t ++ t.map (fun x => v ^^^ x)

def a (v : Nat) := v &&& 31
def b (v : Nat) := (v >>> 5) &&& 31
def c (v : Nat) := (v >>> 10) &&& 31
def e (v : Nat) := v >>> 15

def det (v : Nat) := mul (a v) (e v) ^^^ mul (b v) (c v)

def invAct (v s : Nat) : Nat :=
  let x := s &&& 31
  let y := s >>> 5
  let i := inv (det v)
  (mul i (mul (e v) x ^^^ mul (b v) y)) |||
    ((mul i (mul (c v) x ^^^ mul (a v) y)) <<< 5)

def head (s : Nat) : Nat :=
  (mul 2 (s &&& 31) ^^^ (s >>> 5)) ||| ((mul 2 (s >>> 5)) <<< 5)

def slope (s : Nat) : Nat := mul 16 (s &&& 31) ||| ((mul 16 (s >>> 5)) <<< 5)

def coords : List (Nat × Nat) :=
  (List.range 10).flatMap (fun i => ((List.range 10).filter (fun j => i<j)).map (fun j => (i,j)))

def wedgeBit (a b : Nat) (ij : Nat × Nat) : Bool :=
  Bool.xor (a.testBit ij.1 && b.testBit ij.2) (a.testBit ij.2 && b.testBit ij.1)

def check (bs : List Nat) (s k : Nat) : Bool :=
  let vs := (span bs).filter (fun v => v != 0)
  let ij := coords[k]!
  (bs.length == 8) && (vs.length == 255) &&
  (vs.all (fun v => det v != 0)) &&
  ((vs.foldl (fun z v => Bool.xor z (wedgeBit (invAct v s) (invAct v (head s)) ij)) false) !=
    wedgeBit s (slope s) ij)

theorem cert0 : check [1016351, 721462, 229447, 33409, 99075, 1034260, 512018, 712711] 1 9 = true := by decide

theorem cert1 : check [1016351, 721462, 229447, 33409, 99075, 411655, 315412, 679942] 1 9 = true := by decide

theorem cert2 : check [393228, 196710, 860309, 467201, 795159, 803863, 88066, 98307] 32 11 = true := by decide

theorem cert3 : check [999432, 655412, 229447, 163973, 16662, 590354, 316422, 401411] 1 2 = true := by decide
#print axioms fieldInverses
#print axioms degreeFiveOrbit
#print axioms traceFormula
#print axioms traceKernel
#print axioms cert0
#print axioms cert1
#print axioms cert2
#print axioms cert3

end AU10Cyclic40
