import Std

namespace RankThree28
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Triple := Nat × Nat × Nat

def triples : List Triple := (List.range 11).flatMap fun a =>
  (List.range 11).flatMap fun b =>
    (List.range 11).filterMap fun c =>
      if a < b && b < c then some (a,b,c) else none

def sort3 (a b c : Nat) : Triple :=
  let x := min a b; let y := max a b
  (min x c, min y (max x c), max y c)

def encode (t : Triple) : Nat := t.1 * 121 + t.2.1 * 11 + t.2.2

def representative (scale : Bool) (t : Triple) : Bool :=
  (List.range (if scale then 10 else 1)).all fun i =>
    (List.range 11).all fun b =>
      let a := i + 1
      encode t ≤ encode (sort3 ((a*t.1+b)%11) ((a*t.2.1+b)%11) ((a*t.2.2+b)%11))

def trans : List Triple := triples.filter (representative false)
def affine : List Triple := triples.filter (representative true)

def inv (a : Nat) : Nat := (List.range 11).find? (fun b => a*b%11 == 1) |>.getD 0

def sub (a b : Nat) := (a+11-b)%11

def lagrange (x y z t : Nat) : Nat := sub t y * sub t z * inv (sub x y * sub x z % 11) % 11

def choices (a : Triple) : List Nat := [a.1,a.2.1,a.2.2]

def count (x : UInt32) : Nat :=
  let x : UInt32 := x - ((x >>> (1 : UInt32)) &&& (0x55555555 : UInt32))
  let x : UInt32 := (x &&& (0x33333333 : UInt32)) + ((x >>> (2 : UInt32)) &&& (0x33333333 : UInt32))
  let x : UInt32 := (x + (x >>> (4 : UInt32))) &&& (0x0F0F0F0F : UInt32)
  ((x * (0x01010101 : UInt32)) >>> (24 : UInt32)).toNat

def fibres (A B C : Triple) (x y z t : Nat) : Array UInt32 := Id.run do
  let (u,v,w) := (lagrange x y z t,lagrange y x z t,lagrange z x y t)
  let mut out := Array.replicate 11 (0 : UInt32)
  let mut i := 0
  for a in choices A do
    for b in choices B do
      for c in choices C do
        let k := (u*a+v*b+w*c)%11
        out := out.set! k (out[k]! ||| ((1 : UInt32) <<< UInt32.ofNat i))
        i := i+1
  return out

def topThree (M : UInt32) (F : Array UInt32) : Nat := Id.run do
  let mut a := 0; let mut b := 0; let mut c := 0
  for x in F do
    let n := count (x &&& M)
    if n ≥ a then
      c := b; b := a; a := n
    else if n ≥ b then
      c := b; b := n
    else if n > c then c := n
  return a+b+c

def best (M : UInt32) (Fs : List (Array UInt32)) : Nat × Nat := Id.run do
  let mut n := 28; let mut k := 0; let mut i := 0
  for F in Fs do
    let m := topThree M F
    if m < n then n := m; k := i
    i := i+1
  return (n,k)

def feasible : Nat → UInt32 → List (Array UInt32) → Bool
  | 0, M, _ => count M ≥ 6
  | fuel+1, M, Fs =>
    if count M < 6 then false else
    match Fs with
    | [] => true
    | _ =>
      let (n,k) := best M Fs
      if n < 6 then false else if n == count M then true else
      let F := Fs[k]!
      let rest := Fs.take k ++ Fs.drop (k+1)
      triples.any fun (a,b,c) =>
        let M' := M &&& (F[a]! ||| F[b]! ||| F[c]!)
        count M' ≥ 6 && feasible fuel M' rest

def checkGrid (ts : List Nat) (A B C : Triple) : Bool :=
  match ts with
  | x::y::z::rest => !(feasible rest.length 0x07FFFFFF (rest.map (fibres A B C x y z)))
  | _ => false

def times (excluded : List Nat) := (List.range 11).filter fun t => !(excluded.contains t)

def checkSlice (excluded : List Nat) (A : Triple) (Bs : List Triple) : Bool :=
  Bs.all fun B => trans.all fun C => checkGrid (times excluded) A B C

def checkCase (excluded : List Nat) : Bool := affine.all fun A => checkSlice excluded A trans

theorem normalCounts : trans.length = 15 ∧ affine.length = 2 := by decide
#print axioms normalCounts
-- Native computation is separate from the kernel-only local certificate.
-- Its additional compiler-trust axiom is explicitly reported below.
theorem allRankThreeA : checkCase [0,1,2] = true := by native_decide
theorem allRankThreeB : checkCase [0,1,3] = true := by native_decide
theorem oneGrid : checkGrid (times [0,1,2]) (0,1,2) (0,1,2) (0,1,2) = true := by decide
#print axioms allRankThreeA
#print axioms allRankThreeB
#print axioms oneGrid
end RankThree28
