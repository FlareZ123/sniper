import Std

/-! Independent finite checks for the negative IG-O2 certificates.
The graph is the literal 15-bit code in lexicographic edge order. The
polynomial key is a base-128 exponent vector; the degree bound is <128
because each product of two numerators has at most 2*63 factors.
The target recursion is independent of the author's full-path denominator.
The real-clock integral and positivity bridge are proved on paper.
-/
namespace EGUAtlas8
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def vertices : List Nat := List.range 6
def edges : List (Nat × Nat) := vertices.flatMap fun i =>
  (vertices.filter (i < ·)).map fun j => (i,j)
def bits (s : Nat) : List Nat := vertices.filter (s.testBit ·)
def adj (g i j : Nat) : Bool :=
  if i == j then false else g.testBit (edges.idxOf (min i j, max i j))
def nb (g i : Nat) : Nat :=
  (vertices.filter (adj g i)).foldl (fun s j => s + 2^j) 0
def isMIS (g s : Nat) : Bool :=
  s != 0 && (bits s).all (fun i => (nb g i &&& s) == 0) &&
  vertices.all (fun i => s.testBit i || (nb g i &&& s) != 0)
def targets (g : Nat) : List Nat := (List.range 64).filter (isMIS g)
def active (g t r : Nat) : Nat :=
  ((vertices.filter fun v => r.testBit v ||
    (!t.testBit v && (nb g v &&& (t ^^^ r)) == 0))).foldl (fun s v => s+2^v) 0

abbrev Poly := List (Nat × Int)
def one : Poly := [(0,1)]
def varPoly (i : Nat) : Poly := [(128^i,1)]
def addAux : Nat → Poly → Poly → Poly
  | 0, _, _ => []
  | _+1, [], q => q
  | _+1, p, [] => p
  | k+1, (e,a)::p, (f,b)::q =>
    if e < f then (e,a)::addAux k p ((f,b)::q)
    else if f < e then (f,b)::addAux k ((e,a)::p) q
    else if a+b == 0 then addAux k p q
    else (e,a+b)::addAux k p q

def add (p q : Poly) (sign : Int := 1) : Poly :=
  addAux (p.length+q.length+1) p (q.map fun ec => (ec.1,sign*ec.2))
def mul (p q : Poly) : Poly :=
  p.foldl (fun out ec => add out (q.map fun fd => (ec.1+fd.1,ec.2*fd.2))) []
def lin (s : Nat) : Poly := (bits s).map fun i => (128^i,1)
def dprod (ss : List Nat) : Poly := ss.foldl (fun p s => mul p (lin s)) one

def targetNum (g t : Nat) : Nat → Nat → List Nat × Poly
  | 0, _ => ([],one)
  | fuel+1,r =>
    if r == 0 then ([],one) else
      let a := active g t r
      if (bits a).length == 1 then ([],one) else
        let kids := (bits r).map fun i => (i,targetNum g t fuel (r ^^^ (2^i)))
        let ss := (kids.flatMap fun k => k.2.1).eraseDups
        let p := kids.foldl (fun p k =>
          add p (mul (mul (varPoly k.1) k.2.2)
            (dprod (ss.filter fun s => !k.2.1.contains s)))) ([] : Poly)
        (a::ss,p)

-- Multiset difference: erase just one occurrence of each item of b.
def diff (a b : List Nat) : List Nat := b.foldl List.erase a

def minor (g a b c d : Nat) : Poly :=
  let ts := targets g
  let (A,p) := targetNum g (ts[a]!) 6 (ts[a]!)
  let (B,q) := targetNum g (ts[b]!) 6 (ts[b]!)
  let (C,r) := targetNum g (ts[c]!) 6 (ts[c]!)
  let (D,s) := targetNum g (ts[d]!) 6 (ts[d]!)
  let l := A++B
  let k := C++D
  add (mul (mul p q) (dprod (diff k l)))
      (mul (mul r s) (dprod (diff l k))) (-1)

def check (g a b c d : Nat) (sign : Int) (count : Nat) : Bool :=
  let p := minor g a b c d
  p.length == count && !p.isEmpty && p.all (fun ec => decide (sign*ec.2 > 0))

-- Exact MIS-list checks (these are graph-specific, not supplied abstract data).
example : targets 9442 = [12,25,35,36,49] := by decide
example : targets 4728 = [3,5,9,40,50,52] := by decide
example : targets 4909 = [10,18,37,40,52] := by decide
example : targets 1784 = [3,5,9,34,36,56] := by decide
example : targets 21106 = [9,19,20,34,36,40] := by decide
example : targets 21045 = [18,21,36,42] := by decide
example : targets 4857 = [5,9,34,40,52] := by decide
example : targets 24113 = [5,9,17,18,42] := by decide
example : targets 20723 = [9,17,20,34,44] := by decide
example : targets 22321 = [5,9,10,17,18,36,40] := by decide
example : targets 21118 = [3,18,20,34,36,40] := by decide

theorem cert11 : check 9442 0 4 1 3 (-1) 71 = true := by decide +kernel
theorem cert15 : check 4728 0 3 2 4 (-1) 102 = true := by decide +kernel
theorem cert29 : check 4909 0 4 1 3 1 98 = true := by decide +kernel
theorem cert30 : check 1784 0 5 2 3 1 79 = true := by decide +kernel
theorem cert34 : check 21106 0 3 1 5 (-1) 79 = true := by decide +kernel
theorem cert35 : check 21045 0 2 1 3 (-1) 391 = true := by decide +kernel
theorem cert44 : check 4857 0 3 1 4 (-1) 70 = true := by decide +kernel
theorem cert52 : check 24113 1 3 2 4 (-1) 70 = true := by decide +kernel
theorem cert53 : check 20723 0 2 1 4 (-1) 70 = true := by decide +kernel
theorem cert57 : check 22321 0 6 1 5 1 1 = true := by decide +kernel
theorem cert71 : check 21118 1 4 2 3 1 1 = true := by decide +kernel

#print axioms cert11
#print axioms cert15
#print axioms cert29
#print axioms cert30
#print axioms cert34
#print axioms cert35
#print axioms cert44
#print axioms cert52
#print axioms cert53
#print axioms cert57
#print axioms cert71
end EGUAtlas8
