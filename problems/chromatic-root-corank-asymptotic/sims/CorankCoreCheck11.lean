import Std

/- Exact arithmetic for finite-corank chromatic-root certificates.
   Graph/coloring and complex disk bridges are proved in the manuscript. -/
namespace CorankFinite11
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Edge := Nat × Nat
structure Term where
  mask : Nat
  degree : Nat
  coeff : Int
  deriving Repr, DecidableEq

-- Component labels, merged directly; selected redundant edges count nullity.
def nullity (n : Nat) (es : List Edge) (mask : Nat) : Nat :=
  ((es.zipIdx).foldl (fun (state : List Nat × Nat) (item : Edge × Nat) =>
    if mask.testBit item.2 then
      let a := (state.1[item.1.1]?).getD n
      let b := (state.1[item.1.2]?).getD n
      if a=b then (state.1,state.2+1)
      else (state.1.map (fun x => if x=a then b else x),state.2)
    else state) (List.range n,0)).2

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

-- Coefficientwise subset-zeta identity. This checks W_F without trusting
-- the Python cycle-basis or packed-integer Mobius implementation.
def termsCheck (n k : Nat) (es : List Edge) (ts : List Term) (start count : Nat) : Bool :=
  (List.range count).all fun i =>
    let mask := start+i
    let nn := nullity n es mask
    (List.range (k+1)).all fun d =>
      ts.foldl (fun s t => if Nat.land mask t.mask = t.mask && t.degree=d then s+t.coeff else s)
        (if d=0 then 1 else 0) = (choose nn d : Int)

def pop (m mask : Nat) : Nat :=
  ((List.range m).filter fun i => mask.testBit i).length

def sumLens (ls : List Nat) (mask : Nat) : Nat :=
  (ls.zipIdx).foldl (fun s (l,i) => if mask.testBit i then s+l else s) 0

def pget (p : List Int) (i : Nat) : Int := (p[i]?).getD 0

def weight (N D M i : Nat) : Nat := D^i * N^(M-i)

def raw (ts : List Term) (ls ws : List Nat) : Nat :=
  ts.foldl (fun s t => s+t.coeff.natAbs*(ws[sumLens ls t.mask-t.degree]?).getD 0) 0

def normPoly (ts : List Term) (ls : List Nat) : List Int :=
  (List.range (ls.foldl (·+·) 0 + 1)).map fun j =>
    if j=0 then 1 else
    ts.foldl (fun s t =>
      let d := sumLens ls t.mask
      if d-t.degree=j then s+(if d%2=0 then t.coeff else -t.coeff) else s) 0

def primitive (p : List Int) : List Int :=
  let g := p.foldl (fun g a => Nat.gcd g a.natAbs) 0
  if g = 0 then p else p.map (fun a => a / (g : Int))

def schurAux : Nat → List Int → Int
  | 0, _ => 0
  | fuel+1, p =>
    if p.length ≤ 1 then
      if p.headD 0 = 0 then 0 else 1
    else
      let a := p.headD 0
      let b := p.getLastD 0
      if b.natAbs > a.natAbs then -1
      else if b.natAbs = a.natAbs then 0
      else schurAux fuel (primitive ((p.zipWith (fun x y => a*x-b*y) p.reverse).dropLast))

-- p is in ascending x powers; reversed interpretation gives w polynomial.
def schur (N D : Nat) (p : List Int) : Int :=
  schurAux p.length (primitive ((p.zipIdx).map fun (a,i) => a*(N:Int)^(p.length-1-i)*(D:Int)^i))

def l1 (p : List Int) (ws : List Nat) : Nat :=
  (p.zipIdx).foldl (fun s (c,j) => if j=0 then s else s+c.natAbs*(ws[j]?).getD 0) 0

def minimumLens (es : List Edge) : List Nat :=
  (es.zipIdx).map fun (e,i) => if i=0 then 1 else if (es[i-1]?).getD (0,0)=e then 2 else 1

-- At a partial node, all unassigned entries are lower bounds.
-- Setting i to x also raises the lower bounds of its later parallel copies.
def updateLens (es : List Edge) (ls : List Nat) (i x : Nat) : List Nat :=
  (ls.zipIdx).map fun (l,j) =>
    if j=i then x
    else if j>i && (es[j]?).getD (0,0)=(es[i]?).getD (0,0) then max l x else l

def isK4 (n k : Nat) (es : List Edge) (ls : List Nat) : Bool :=
  n=4 && k=3 && es.length=6 && es.Nodup && ls.all (·=1)

def checkShort (n k N D L : Nat) (es : List Edge) (ts : List Term)
    (ws : List Nat) (one : Nat) : Nat → Nat → List Nat → Bool
  | 0, _, ls =>
    if isK4 n k es ls then true else
    let p := normPoly ts ls
    l1 p ws < one || schur N D p = 1
  | fuel+1, i, ls =>
    if raw ts ls ws < one then true else
    let lo := (ls[i]?).getD 1
    (List.range (L-lo)).all fun d =>
      checkShort n k N D L es ts ws one fuel (i+1) (updateLens es ls i (lo+d))

def tail (ts : List Term) (m e L : Nat) (ws : List Nat) : Nat :=
  ts.foldl (fun s t => if t.mask.testBit e then
    s+t.coeff.natAbs*(ws[L+pop m t.mask-1-t.degree]?).getD 0 else s) 0

-- a/b is the certified anchor lower bound. Check tail < a/(2b).
def checkGiven (n k N D L a b : Nat) (es : List Edge) (ts : List Term) : Bool :=
  let m := es.length
  let M := m*L
  let ws := (List.range (M+1)).map (weight N D M)
  let one := N^M
  (List.range m).all (fun e => 2*b*tail ts m e L ws < a*one) &&
  checkShort n k N D L es ts ws one m 0 (minimumLens es)


end CorankFinite11
