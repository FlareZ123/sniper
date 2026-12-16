import Lean
open Lean.Grind

/-! Core certificates for the sharper carrier classification and the binary
    scalar-copy construction.  Geometric arguments are in the manuscript. -/
namespace GapOneSharp99

-- Seven projective points: at each, a functional on a binary plane has
-- either one or three nonzero zeros. Their total cannot be fourteen.
theorem binaryIncidenceParity (a b c d e f g : Nat)
    (ha : a=1 ∨ a=3) (hb : b=1 ∨ b=3) (hc : c=1 ∨ c=3)
    (hd : d=1 ∨ d=3) (he : e=1 ∨ e=3) (hf : f=1 ∨ f=3)
    (hg : g=1 ∨ g=3) : a+b+c+d+e+f+g ≠ 14 := by omega

-- Exact irreducible binary quadratic branch. Q=s²+st+t².
-- qa and qb encode (s²,st,t²). A cubic t*Qa+s*Qb is zero modulo Q
-- iff both these coefficient bits vanish (xi²=xi+1, xi³=1).
def beta (n i : Nat) : Bool := n.testBit i

def modQ (qa qb : Nat) : Bool × Bool :=
  (xor (xor (beta qb 0) (beta qa 2)) (xor (beta qa 1) (beta qb 2)),
   xor (xor (beta qa 0) (beta qb 1)) (xor (beta qa 1) (beta qb 2)))

-- Normals to the three lines are (0,1),(1,0),(1,1).
-- Their affine constants add to this bit for the two choices of C.
def parity0 (qa qb : Nat) : Bool :=
  xor (xor (beta qb 0) (beta qb 1)) (xor (beta qa 0) (beta qa 2))

def parity1 (qa qb : Nat) : Bool := xor (parity0 qa qb) (modQ qa qb).2

theorem nonconcurrentBinary :
  (List.range 8).all (fun a => (List.range 8).all (fun b =>
    if modQ a b == (false,false) then true else parity0 a b || parity1 a b)) = true := by decide

-- Check the moment triples and the affine line constants by constructing
-- the actual rank-one candidate with x wedge y = 1.
def dot3 (a b : Nat) : Bool := xor (xor (a.testBit 0 && b.testBit 0)
  (a.testBit 1 && b.testBit 1)) (a.testBit 2 && b.testBit 2)

def moment (c y : Nat) : Nat := Id.run do
  let s := y &&& 1
  let t := (y >>> 1) &&& 1
  let u := ((c*s) ^^^ t) &&& 1
  let v := (s ^^^ ((c ^^^ 1)*t)) &&& 1
  let h0 := (c ^^^ 1 ^^^ (u*s)) &&& 1
  let h1 := (1 ^^^ (u*t)) &&& 1
  let h2 := v*t
  return h0 ||| (h1 <<< 1) ||| (h2 <<< 2)

def affineConst (qa qb c y : Nat) : Bool :=
  xor (y.testBit 1 && dot3 qa (moment c y)) (y.testBit 0 && dot3 qb (moment c y))

def actualParity (qa qb c : Nat) : Bool :=
  xor (xor (affineConst qa qb c 1) (affineConst qa qb c 2)) (affineConst qa qb c 3)

theorem momentTable :
  (List.range 2).map (fun c => ([1,2,3] : List Nat).map (moment c)) = [[3,5,0],[3,0,6]] := by decide

theorem actualParityCorrect :
  (List.range 8).all (fun a => (List.range 8).all (fun b =>
    actualParity a b 0 == parity0 a b && actualParity a b 1 == parity1 a b)) = true := by decide

-- In the quartic positive witness, every nonzero cubic in the auxiliary
-- span has at least three Fano zeros. This is the robustness check when
-- an additional cubic relation is present in carrier degree >= 10.
def mons (d : Nat) : List (Nat × Nat × Nat) :=
  (List.range (d+1)).flatMap fun i =>
    (List.range (d-i+1)).map fun j => (i,j,d-i-j)

def comb (mask : Nat) (bs : List Nat) : Nat :=
  (List.range bs.length).foldl (fun c i => if mask.testBit i then c ^^^ bs[i]! else c) 0

def eval (d f p : Nat) : Bool :=
  ((mons d).zipIdx).foldl (fun s ((i,j,k),l) =>
    xor s (f.testBit l && ((i==0 || p.testBit 0) && (j==0 || p.testBit 1) && (k==0 || p.testBit 2)))) false

def zeros (d f : Nat) : Nat := ((List.range 7).filter fun p => !eval d f (p+1)).length

theorem quarticWitnessRobust :
  (List.range 15).all (fun i =>
    let f := comb (i+1) [2,4,16,200]
    f != 0 && zeros 3 f >= 3) = true := by decide

#print axioms binaryIncidenceParity
#print axioms nonconcurrentBinary
#print axioms momentTable
#print axioms actualParityCorrect
#print axioms quarticWitnessRobust
end GapOneSharp99
