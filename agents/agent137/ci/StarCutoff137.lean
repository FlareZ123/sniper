import Std
namespace StarCutoff137

-- A subset describes the sum of those coordinates in a six-gap simplex.
abbrev Term := Int × List Nat
abbrev Expr := List Term

def rising (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rising a n * (a+n)

def choose (n k : Nat) : Nat := if k <= n then rising (n-k+1) k / rising 1 k else 0

-- Common-denominator moment numerator E[S_I^p S_J^q]*(6)_(p+q).
-- Split I,J into the two disjoint differences and their common part.
def pairMoment (I J : List Nat) (p q : Nat) : Nat :=
  let a := (I.filter fun i => !(J.contains i)).length
  let b := (J.filter fun j => !(I.contains j)).length
  let c := (I.filter fun i => J.contains i).length
  ((List.range (p+1)).map fun i =>
    ((List.range (q+1)).map fun j =>
      choose p i * choose q j * rising a i * rising b j * rising c (p+q-i-j)).sum).sum

def meanNum (E : Expr) (p : Nat) : Int :=
  (E.map fun z => z.1 * (rising z.2.length p : Int)).sum

def prodNum (E F : Expr) (p q : Nat) : Int :=
  (E.map fun z => (F.map fun w => z.1*w.1*(pairMoment z.2 w.2 p q : Int)).sum).sum

def negExpr (E : Expr) : Expr := E.map fun z => (-z.1,z.2)

-- Coordinate order x,t,y,w,z,v. Y=y+w, Z=z+v, X=x+z.
def pos0 : Expr := [(1,[2,3,4,5]),(1,[1,2,3,4,5]),(5,[2,3]),(2,[5]),(2,[0,4])]
def neg0 : Expr := [(2,[0,2,3,4]),(2,[4]),(2,[4,5]),(1,[1,2,3])]
def pos1 : Expr := [(1,[2,3,4,5]),(1,[1,4,5]),(1,[2,3]),(2,[5]),(2,[0,4])]
def neg1 : Expr := [(2,[0,2,3,4]),(4,[2,3]),(2,[4]),(2,[4,5]),(1,[1])]
def D0 := pos0 ++ negExpr neg0
def D1 := pos1 ++ negExpr neg1
def A : Expr := [(1,[2,3,4,5]),(7,[2,3]),(-1,[4,5])]
def P4 := pos0
def N4 := neg0 ++ [(4,[2,3])]

-- Exact cross-multiplied rational arithmetic for the cutoff.
structure Q where
  num : Int
  den : Int

def q (a b : Int) : Q := ⟨a,b⟩
def add (a b : Q) : Q := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def mul (a b : Q) : Q := q (a.num*b.num) (a.den*b.den)
def pow (a : Q) (n : Nat) : Q := q (a.num^n) (a.den^n)
def lt (a b : Q) : Prop := a.num*b.den < b.num*a.den
local infixl:65 " +q " => add
local infixl:70 " *q " => mul
local infixr:80 " ^q " => pow
local infix:50 " <q " => lt

-- All p are even and positive. The endpoint power differences are decreasing in h.
def dm (p : Nat) := q (prodNum D0 D0 p p + prodNum D1 D1 p p) (rising 6 (2*p))
def m (k n p : Nat) := q (rising k p) (rising n p)
def im (k n p j : Nat) := q (rising k p) (rising (n-k-j) j * rising n (p-j))

def ubNorm (p : Nat) : Q := q (match p with | 4 => 929434 | 6 => 797809 | 8 => 715127 | 10 => 650283 | _ => 596998) 1000000
def ubWeighted (p : Nat) : Q := q (match p with | 4 => 26677 | 6 => 6749 | 8 => 2173 | 10 => 818 | _ => 346) 1000000
def ubTail (k : Nat) : Q := q (match k with | 1 => 1644 | 2 => 9420 | 3 => 39002 | 4 => 134670 | _ => 411424) 1000000000
def mult (k : Nat) : Int := match k with | 1 => 4 | 2 => 13 | 3 => 1 | 4 => 3 | _ => 1
def h1 : Q := (([4,6,8,10,12] : List Nat).map fun (p : Nat) => q 11 (5*(p : Int)) *q m 6 19 p *q ubNorm p).foldl add (q 0 1) +q (q 11 70 *q (([1,2,3,4,5] : List Nat).map fun k => q (mult k) 1 *q im k 19 14 1).foldl add (q 0 1))
def h2 : Q := (([4,6,8,10,12] : List Nat).map fun (p : Nat) => q 11 (5*(p : Int)) *q ubWeighted p).foldl add (q 0 1) +q (q 11 70 *q (([1,2,3,4,5] : List Nat).map fun k => q (mult k) 1 *q ubTail k).foldl add (q 0 1))
def d : Q := q 296115 1000000
def a : Q := q 2280733 1000000

def err : Q := q 3 40 *q h1 +q q 3 3200 *q a *q (d +q h2) +q q 1 160 *q (d +q h2)^q 2
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem norm4 : dm 4 <q (ubNorm 4)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem weighted4 : dm 4 *q m 6 19 8 <q (ubWeighted 4)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem norm6 : dm 6 <q (ubNorm 6)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem weighted6 : dm 6 *q m 6 19 12 <q (ubWeighted 6)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem norm8 : dm 8 <q (ubNorm 8)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem weighted8 : dm 8 *q m 6 19 16 <q (ubWeighted 8)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem norm10 : dm 10 <q (ubNorm 10)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem weighted10 : dm 10 *q m 6 19 20 <q (ubWeighted 10)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem norm12 : dm 12 <q (ubNorm 12)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem weighted12 : dm 12 *q m 6 19 24 <q (ubWeighted 12)^q 2 := by unfold lt; decide
theorem tail1 : im 1 19 28 2 <q (ubTail 1)^q 2 := by unfold lt; decide
theorem tail2 : im 2 19 28 2 <q (ubTail 2)^q 2 := by unfold lt; decide
theorem tail3 : im 3 19 28 2 <q (ubTail 3)^q 2 := by unfold lt; decide
theorem tail4 : im 4 19 28 2 <q (ubTail 4)^q 2 := by unfold lt; decide
theorem tail5 : im 5 19 28 2 <q (ubTail 5)^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem d_bound : (q 22 7)^q 4 *q dm 2 *q m 6 19 4 *q q 1 36 <q d^q 2 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem a_bound : (q 22 7)^q 4 *q q (prodNum A A 2 2) (rising 6 4) *q m 6 19 4 <q a^q 2 := by unfold lt; decide
-- For h<=7/8 and h>=7/8 respectively, the two inverse-root curvature bounds.
theorem inverse_curve_first : q 1 10 *q (q 8 25)^q 2 +q q 1 16 *q (q 8 25)^q 3 <q q 1 80 := by unfold lt; decide
theorem inverse_curve_last : q 21 256 *q q 1 9 +q q 7 64 *q q 1 108 <q q 1 80 := by unfold lt; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cutoff19 : err <q q 21 10000 := by unfold lt; decide
#print axioms norm4
#print axioms weighted4
#print axioms norm6
#print axioms weighted6
#print axioms norm8
#print axioms weighted8
#print axioms norm10
#print axioms weighted10
#print axioms norm12
#print axioms weighted12
#print axioms tail1
#print axioms tail2
#print axioms tail3
#print axioms tail4
#print axioms tail5
#print axioms d_bound
#print axioms a_bound
#print axioms inverse_curve_first
#print axioms inverse_curve_last
#print axioms cutoff19
end StarCutoff137
