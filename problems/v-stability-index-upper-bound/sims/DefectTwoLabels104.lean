import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace DefectTwoLabels104
abbrev V := Int × Int × Int

def add (a b : V) : V := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def sub (a b : V) : V := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)
def cross (a b : V) : V := (a.2.1*b.2.2-a.2.2*b.2.1,a.2.2*b.1-a.1*b.2.2,a.1*b.2.1-a.2.1*b.1)
def dot (a b : V) : Int := a.1*b.1+a.2.1*b.2.1+a.2.2*b.2.2
def det (a b c : V) : Int := dot (cross a b) c
def gvec (v : V) : Nat := Nat.gcd v.1.natAbs (Nat.gcd v.2.1.natAbs v.2.2.natAbs)
def twoEqual (v : V) : Bool :=
  v == (0,0,0) ||
  (v.1 == 0 && v.2.1 == v.2.2) ||
  (v.2.1 == 0 && v.1 == v.2.2) ||
  (v.2.2 == 0 && v.1 == v.2.1)
def ls3 : List V := [(0,0,0),(1,0,0),(0,1,0)]
def ls4 : List V := [(0,0,0),(1,0,0),(0,1,0),(0,0,1)]
def sums (xs : List V) : List V := xs.flatMap fun x => xs.map (add x)
def except (xs : List V) (i : Nat) : List V := xs.take i ++ xs.drop (i+1)
def rels (xs : List V) (h : V) (i : Nat) : List V :=
  (sums (except xs i)).map fun t => sub (add h (xs.getD i (0,0,0))) t

def check3 : Bool := (sums (ls3.drop 1)).all fun h =>
  (rels ls3 h 1).all fun a => (rels ls3 h 2).all fun b =>
    [3,4,5,7].contains (a.1*b.2.1-a.2.1*b.1).natAbs

def checkSingular (a b c : V) : Bool :=
  let x := cross a b; let y := cross a c; let z := cross b c
  let g := Nat.gcd (gvec x) (Nat.gcd (gvec y) (gvec z))
  g == 1 || (g == 3 && twoEqual x && twoEqual y && twoEqual z)

def check4 : Bool := (sums (ls4.drop 1)).all fun h =>
  (rels ls4 h 1).all fun a => (rels ls4 h 2).all fun b => (rels ls4 h 3).all fun c =>
    let t := (det a b c).natAbs
    if t == 0 then checkSingular a b c else t <= 15

def boundaryRels (i : Nat) : List V :=
  (sums (if i==0 then ls4.drop 1 else (except ls4 i).drop 1)).map fun t => sub (ls4.getD i (0,0,0)) t

def checkBoundary4 : Bool :=
  (boundaryRels 0).all fun a => (boundaryRels 1).all fun b =>
  (boundaryRels 2).all fun c => (boundaryRels 3).all fun e =>
    let g := Nat.gcd (det a b c).natAbs (Nat.gcd (det a b e).natAbs (Nat.gcd (det a c e).natAbs (det b c e).natAbs))
    0 < g && g <= 5

theorem obstruction3 : check3 = true := by decide
#print axioms obstruction3
theorem obstruction4 : check4 = true := by decide
#print axioms obstruction4
theorem boundary4 : checkBoundary4 = true := by decide
#print axioms boundary4

-- The high-block quotient is t-lambda*s modulo p.
def cls (p l s t : Nat) : Nat := (t+p*p-l*s)%p

def dist (p l r : Nat) : Nat :=
  (List.range p).foldl (fun m s => (List.range p).foldl (fun z t => if cls p l s t == r then min z (s+t) else z) m) (2*p)
def diameter (p l : Nat) : Nat := (List.range p).foldl (fun m r => max m (dist p l r)) 0

def inside (p l A B r : Nat) : Bool :=
  (List.range (A+1)).any fun s => (List.range (B+1)).any fun t => cls p l s t == r

def coversTriple (p l D x y : Nat) : Bool :=
  (List.range p).any fun h => (List.range (D+1)).any fun A =>
    let B := D-A
    inside p l A B h && inside p l A B ((x+h)%p) && inside p l A B ((y+h)%p)

def blockCheck (p : Nat) : Bool := (List.range p).all fun l =>
  if p%2==1 && l==1 then
    diameter p l == (p-1)/2 && p-(p+2)/3 <= diameter p l + 1
  else (List.range p).all fun x => (List.range p).all fun y => coversTriple p l (diameter p l) x y

theorem block3 : blockCheck 3 = true := by decide
#print axioms block3
theorem block4 : blockCheck 4 = true := by decide
#print axioms block4
theorem block5 : blockCheck 5 = true := by decide
#print axioms block5
theorem block7 : blockCheck 7 = true := by decide
#print axioms block7

theorem smallArc (q : Nat) (hq : 1 <= q) : 2*(2*q/3) <= 2*q-2 := by omega
#print axioms smallArc
theorem balancedArc (q : Nat) (hq : 4 <= q) : 2*(2*q/3)+(q-1)/2 <= 2*q-2 := by omega
#print axioms balancedArc
theorem fourArc (d : Nat) (hd : 1 <= d) : 2*(3*d/4) <= 2*d-2 := by omega
#print axioms fourArc
end DefectTwoLabels104
