import Lean
set_option maxRecDepth 8192
set_option maxHeartbeats 0
abbrev Triple := Nat × Nat × Nat
abbrev Profile := Nat × Nat × Nat × Nat
def triples : List Triple := (List.range 5).flatMap fun a =>
  (List.range 5).flatMap fun b => (List.range 5).map fun c => (a,b,c)
def tsum (x : Triple) : Nat := x.1+x.2.1+x.2.2
def fact : Nat → Nat | 0 => 1 | n+1 => (n+1)*fact n
def le3 (x y : Triple) : Bool := x.1 <= y.1 && x.2.1 <= y.2.1 && x.2.2 <= y.2.2
def sub3 (x y : Triple) : Triple := (x.1-y.1,x.2.1-y.2.1,x.2.2-y.2.2)
def add3 (x y : Triple) : Triple := (x.1+y.1,x.2.1+y.2.1,x.2.2+y.2.2)
def index3 (x : Triple) : Nat := 25*x.1+5*x.2.1+x.2.2
def small3 : List Triple := triples.filter fun t => tsum t <= 4
def targets7 : List Triple := triples.filter fun t => tsum t == 7 && t.2.2 <= 1
def subCoeff (a e : Triple) : Nat :=
  small3.foldl (fun s b => if le3 b e then
    (s + (fact (tsum b) / (fact b.1 * fact b.2.1 * fact b.2.2)) *
      (5-a.1)^b.1 * (5-a.2.1)^b.2.1 * (5-a.2.2)^b.2.2) % 5
    else s) 0
theorem nonzeroSumNotDivisor : triples.all (fun a =>
  tsum a % 5 == 4 || targets7.any (fun e => subCoeff a e != 0)) = true := by decide
def capBound (r : Nat) : Nat := match r with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | _ => 32
def allowed (a b c d : Nat) : Bool :=
  4*a+3*b+2*c+d == 13 && a+b > 0 && a+b <= 4 &&
  (a == 0 || b+c+d <= capBound (4-a)) && c <= capBound (4-a-b) &&
  (b == 0 || a+b+c+d <= 8)
def profiles : List Profile := (List.range 5).flatMap fun a => (List.range 5).flatMap fun b =>
  (List.range 7).flatMap fun c => ((List.range 14).filter fun d => allowed a b c d).map fun d => (a,b,c,d)
theorem highProfiles : profiles = [(0,1,3,4),(0,1,4,2),(0,1,5,0),(0,2,1,5),(0,2,2,3),
 (0,3,0,4),(0,3,1,2),(0,4,0,1),(1,0,3,3),(1,0,4,1),(1,1,1,4),(1,1,2,2),
 (1,2,0,3),(1,2,1,1),(1,3,0,0),(2,1,1,0),(3,0,0,1)] := by decide
-- Gaussian feasibility over F5, with RHS as the final matrix column.
-- Eliminate a pivot without division: p*row-r*pivot.
def elim : Nat → List (List Nat) → Bool
  | 0, rows => rows.all (fun r => r.head! == 0)
  | n+1, rows =>
    match rows.find? (fun r => r.head! != 0) with
    | none => elim n (rows.map List.tail)
    | some p =>
      let rows' := rows.map (fun r => List.zipWith (fun x y =>
        (p.head! * x + 25 - r.head! * y) % 5) r.tail p.tail)
      elim n (rows'.filter (fun r => r.any (fun x => x != 0)))
abbrev Poly := Array Nat
def emptyPoly : Poly := Array.replicate 125 0
def units : List Triple := [(1,0,0),(0,1,0),(0,0,1)]
def linearTerms (v : Triple) : List (Triple × Nat) := units.zip [v.1,v.2.1,v.2.2]
def prodTerms (vs : List Triple) : List (Triple × Nat) :=
  vs.foldl (fun acc v => acc.flatMap (fun (t,c) =>
    (linearTerms v).map (fun (u,d) => (add3 t u,(c*d)%5)))) [((0,0,0),1)]
def poly (vs : List Triple) : Poly := (prodTerms vs).foldl (fun a (e,c) =>
  let i := index3 e; a.set! i ((a[i]! + c)%5)) emptyPoly
def inDim (d : Nat) (e : Triple) : Bool := d == 3 || e.2.2 == 0
def mons (d s : Nat) : List Triple := triples.filter (fun t => inDim d t && tsum t == s)
def eqRows (d s k : Nat) (l : Triple) (p : Poly) : List (List Nat) :=
  let unknowns := mons d s
  ((mons d (s+k)).filter (fun e => le3 l e)).map (fun e =>
    (unknowns.map (fun b => if le3 b e then p[index3 (sub3 e b)]! else 0)) ++ [1])
def feasible (d s : Nat) (l a b c : Triple) : Bool :=
  let rows := eqRows d s 2 l (poly [a,b]) ++ eqRows d s 2 l (poly [a,c]) ++
    eqRows d s 2 l (poly [b,c]) ++ eqRows d s 3 l (poly [a,b,c])
  elim (mons d s).length rows
def anchors (d : Nat) : List Triple := triples.filter (fun t => inDim d t && tsum t % 5 == 1)
def orderedAnchorTriples (d : Nat) : List (Triple × Triple × Triple) :=
  let vs := anchors d
  vs.flatMap (fun a => (vs.filter (fun b => index3 a <= index3 b)).flatMap (fun b =>
    (vs.filter (fun c => index3 b <= index3 c)).map (fun c => (a,b,c))))
def survivor2 : List (Triple × Triple × Triple) := (orderedAnchorTriples 2).filter (fun (a,b,c) =>
  feasible 2 1 (1,2,0) a b c)
theorem anchor2 : survivor2 = [((0,1,0),(0,1,0),(1,0,0))] := by decide
-- Quotient unordered triples by simultaneous permutation of coordinates.
def perm3 (k : Nat) (v : Triple) : Triple :=
  match k with
  | 0 => v
  | 1 => (v.1,v.2.2,v.2.1)
  | 2 => (v.2.1,v.1,v.2.2)
  | 3 => (v.2.1,v.2.2,v.1)
  | 4 => (v.2.2,v.1,v.2.1)
  | _ => (v.2.2,v.2.1,v.1)

def sortedCode (a b c : Nat) : Nat :=
  let lo := min a (min b c); let hi := max a (max b c)
  lo*15625+(a+b+c-lo-hi)*125+hi

def canonical (a b c : Triple) : Bool :=
  let code := sortedCode (index3 a) (index3 b) (index3 c)
  (List.range 6).all (fun k => code <= sortedCode (index3 (perm3 k a))
    (index3 (perm3 k b)) (index3 (perm3 k c)))

def reps3 : List (Triple × Triple × Triple) := (orderedAnchorTriples 3).filter
  (fun (a,b,c) => canonical a b c)

theorem anchorOrbitCount : reps3.length = 533 := by decide

def survivor3 : List (Triple × Triple × Triple) := reps3.filter (fun (a,b,c) =>
  feasible 3 3 (1,1,1) a b c)

#print axioms nonzeroSumNotDivisor
#print axioms highProfiles
#print axioms anchor2
#print axioms anchorOrbitCount
#eval survivor3
