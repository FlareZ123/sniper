import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true

namespace CriticalPairsB4Finite52

-- A sparse polynomial: exponents are packed in base 16 (v,u,z).
-- All computations below have total weighted degree <= 6, so there is no aliasing.
abbrev Poly := List (Nat × Int)
def cn (c : Int) : Poly := [(0,c)]
def V : Poly := [(1,1)]
def U : Poly := [(16,1)]
def Z : Poly := [(256,1)]
def ins (p : Int) (e : Nat) (c : Int) : Poly → Poly
  | [] => if c%p == 0 then [] else [(e,c%p)]
  | (f,d)::xs => if e < f then
      if c%p == 0 then (f,d)::xs else (e,c%p)::(f,d)::xs
    else if e == f then if (c+d)%p == 0 then xs else (e,(c+d)%p)::xs
    else (f,d)::ins p e c xs

def add (p : Int) (a b : Poly) : Poly := b.foldl (fun r (e,c) => ins p e c r) (a.foldl (fun r (e,c) => ins p e c r) [])
def sc (p c : Int) (a : Poly) : Poly := a.foldl (fun r (e,d) => ins p e (c*d) r) []
def mul (p : Int) (a b : Poly) : Poly := a.foldl (fun r (e,c) => b.foldl (fun s (f,d) => ins p (e+f) (c*d) s) r) []
def eq (p : Int) (a b : Poly) : Bool := (add p a (sc p (-1) b)).isEmpty

def sq (p : Int) (a : Poly) : Poly := mul p a a
def cube (p : Int) (a : Poly) : Poly := mul p a (sq p a)
def sum (p : Int) (xs : List Poly) : Poly := xs.foldl (add p) []
def rising (n : Int) (l : Nat) : Int := (List.range l).foldl (fun r k => r*(n+Int.ofNat k)) 1
def inv (p x : Int) : Int := ((List.range p.toNat).find? (fun n => x*Int.ofNat n%p == 1)).map Int.ofNat |>.getD 0

def W (a p : Int) (j s l side : Nat) : Int :=
  let n := a+3-j
  let i := a-1-s
  let y := (4 : Int)-j+s
  let d := if side == 0 then i else y
  rising n l * (i-y+(if side == 0 then Int.ofNat l else -(Int.ofNat l))) * inv p (rising (d+1) l) %p

abbrev Cfs := List (List Poly)
def cf (C : Cfs) (side j : Nat) : Poly := (C[side]?.getD [])[j]?.getD []
def redFuel (p : Int) (C : Cfs) (side h : Nat) : Nat → Nat → Poly
  | _, 0 => cn 1
  | 0, _+1 => []
  | fuel+1, l+1 => if l+1 < h then [] else
      (List.range (l+1)).foldl (fun r k => add p r (mul p (cf C side (k+1)) (redFuel p C side h fuel (l-k)))) []

def red (p : Int) (C : Cfs) (side h l : Nat) : Poly := redFuel p C side h l l

def row (a p : Int) (C : Cfs) (j s : Nat) : Poly :=
  let main := sc p (a-5+j-2*s) (cf C 2 j)
  (List.range j).foldl (fun r k =>
    let l := k+1
    let f := cf C 2 (j-l)
    let x := if s+1 <= l then sc p (W a p j s l 0) (red p C 0 (s+1) l) else []
    let y := if j-s <= l then sc p (W a p j s l 1) (red p C 1 (j-s) l) else []
    add p r (mul p f (add p x y))) main

def rows (a p : Int) (C : Cfs) (j : Nat) : List Poly := ((List.range j).drop (j-4)).map (row a p C j)
def rowMatches (p : Int) (xs ys : List Poly) : Bool := xs.length == ys.length && (xs.zip ys).all (fun (x,y) => eq p x y)

def extend4 (C : Cfs) (a b f : Poly) : Cfs := [(C[0]?.getD [])++[a],(C[1]?.getD [])++[b],(C[2]?.getD [])++[f]]
def extendAF (C : Cfs) (a f : Poly) : Cfs := [(C[0]?.getD [])++[a],C[1]?.getD [],(C[2]?.getD [])++[f]]
def replace (p : Int) (slot : Nat) (x : Int) (C : Cfs) : Cfs :=
  C.map (fun cs => cs.map (fun a => a.foldl (fun r (e,c) =>
    let d := e / slot %16
    ins p (e-d*slot) (c*x^d) r) []))

-- Exact solved rows, with u the coefficient deviation and z=A3.
def init10 : Cfs := let p := 31; [[[],[],sc p 4 (sq p V),Z],[[],V,add p (sc p 23 (sq p V)) U,sum p [sc p 14 (mul p V U),sc p 5 Z]],[cn 1,sc p 13 V,U,sum p [sc p 28 (cube p V),sc p 7 (mul p V U),sc p 5 Z]]]
def init26 : Cfs := let p := 31; [[[],[],add p (sc p 24 (sq p V)) U,Z],[[],V,sum p [sc p 7 (sq p V),sc p 29 U],sum p [sc p 8 (cube p V),sc p 3 (mul p V U),sc p 10 Z]],[cn 1,sc p 6 V,sum p [sc p 13 (sq p V),sc p 16 U],sum p [cube p V,sc p 2 (mul p V U),sc p 13 Z]]]
def init7 : Cfs := let p := 13; [[[],[],add p (sc p 4 (sq p V)) U,Z],[[],V,sum p [sc p 8 (sq p V),sc p 7 U],sum p [sc p 4 (cube p V),sc p 9 (mul p V U),sc p 11 Z]],[cn 1,sc p 5 V,sum p [sc p 11 (sq p V),sc p 4 U],sum p [sc p 6 (cube p V),sc p 11 (mul p V U),sc p 10 Z]]]

def lower (a p c : Int) (C : Cfs) : Bool :=
  rowMatches p (rows a p C 1) [[]] && rowMatches p (rows a p C 2) [[],[]] &&
  rowMatches p (rows a p C 3) [[],[],sc p c (mul p V U)]

theorem lower10 : lower 10 31 29 init10 = true := by decide
theorem lower26 : lower 26 31 26 init26 = true := by decide
theorem lower7 : lower 7 13 11 init7 = true := by decide

def v1 (p : Int) (C : Cfs) : Cfs := replace p 16 0 (replace p 1 1 C)
def v0 (p : Int) (C : Cfs) : Cfs := replace p 1 0 C

def fourth1 (a p c a1 a0 b1 b0 f1 f0 : Int) (C : Cfs) : Bool :=
  let pol := fun x y => add p (sc p x Z) (cn y)
  let R := extend4 (v1 p C) (pol a1 a0) (pol b1 b0) (pol f1 f0)
  rowMatches p (rows a p R 4) [[],[],[],sc p c Z]

theorem fourthOne10 : fourth1 10 31 4 25 24 22 10 19 0 init10 = true := by decide
theorem fourthOne26 : fourth1 26 31 6 3 1 11 26 26 11 init26 = true := by decide
theorem fourthOne7 : fourth1 7 13 12 9 9 11 0 5 9 init7 = true := by decide

def fourth0 (a p c aa bb ff : Int) (C : Cfs) : Bool :=
  let R := extend4 (v0 p C) (sc p aa (sq p U)) (sc p bb (sq p U)) (sc p ff (sq p U))
  rowMatches p (rows a p R 4) [[],[],[],sc p c (sq p U)]

theorem fourthZero10 : fourth0 10 31 15 6 17 0 init10 = true := by decide
theorem fourthZero26 : fourth0 26 31 29 3 5 10 init26 = true := by decide
theorem fourthZero7 : fourth0 7 13 7 7 12 4 init7 = true := by decide

def sixth (a p aa ff r s : Int) (C : Cfs) : Bool :=
  let R := extend4 (replace p 16 0 (v0 p C)) [] [] []
  let R := extendAF R [] []
  let T := extendAF R (sc p aa (sq p Z)) (sc p ff (sq p Z))
  rowMatches p (rows a p R 5) [[],[],[],[]] &&
  rowMatches p (rows a p T 6) [[],[],sc p r (sq p Z),sc p s (sq p Z)]

theorem sixth10 : sixth 10 31 8 17 14 30 init10 = true := by decide
theorem sixth26 : sixth 26 31 14 3 4 27 init26 = true := by decide
theorem sixth7 : sixth 7 13 6 9 0 0 init7 = true := by decide

def witnessA : List Nat := [0,4,7,8,10,11,12]
def witnessB : List Nat := [0,7,8,11]
def rsum (A B : List Nat) (p : Nat) : List Nat :=
  (List.range p).filter (fun t => A.any (fun x => B.any (fun y => x != y && (x+y)%p == t)))
def progression (A : List Nat) (p : Nat) : Bool :=
  (List.range p).any (fun c => ((List.range p).drop 1).any (fun d =>
    (List.range A.length).all (fun j => A.contains ((c+j*d)%p))))
theorem witness : rsum witnessA witnessB 13 = [2,4,5,6,7,8,10,11,12] := by decide
theorem witness_nonap : progression witnessA 13 = false := by decide

-- The two remaining E-branch norm candidates, p=29 and p=31.
def E (a : Nat) : Int := (a:Int)^2-10*a+31
def F (a : Nat) : Int := (a:Int)^2-5*a+12
def roots (p : Nat) (f : Nat → Int) : List Nat :=
  ((List.range (p-4)).drop 7).filter (fun a => f a % Int.ofNat p == 0)
theorem E29 : roots 29 E = [14] := by decide
theorem E31 : roots 31 E = [10] := by decide
theorem F13 : roots 13 F = [7] := by decide
theorem F31 : roots 31 F = [10,26] := by decide

def singular29 (v z : Nat) : Bool :=
  let a : Int := 14
  let v : Int := v
  let z : Int := z
  (z*((19747*a-141267)*z+(-3765*a-4185)*v^2)%29 == 0) &&
  (v*z*((1963577*a-7862344)*z+(-227175*a+999750)*v^2)%29 == 0) &&
  (v*z*((1464218*a+1544823)*z+(342402*a-1080474)*v^2)%29 == 0)
theorem singular29_only_model : ((List.range 29).all (fun v => (List.range 29).all (fun z => !singular29 v z || z == 0))) = true := by decide

#print axioms lower10
#print axioms lower26
#print axioms lower7
#print axioms fourthOne10
#print axioms fourthOne26
#print axioms fourthOne7
#print axioms fourthZero10
#print axioms fourthZero26
#print axioms fourthZero7
#print axioms sixth10
#print axioms sixth26
#print axioms sixth7
#print axioms witness
#print axioms witness_nonap
#print axioms E29
#print axioms E31
#print axioms F13
#print axioms F31
#print axioms singular29_only_model

end CriticalPairsB4Finite52
