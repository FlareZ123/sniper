import Std

/-! Finite certificate for dense-baseline safe degree-five recovery.
All rows are (baseline, A perturbations, B coefficients), scaled by 12.
The real-polynomial and support geometry arguments are in the manuscript. -/
namespace SevenPointPrivate3
abbrev Row := Int × List Int × List Int
abbrev Table := Nat × Nat × List Row × Int

def tables : List Table := [
 (1,1,[(3,[-12],[4]),(3,[-12],[6]),(3,[-12],[8]),(3,[-12],[12])],29958097506140160),
 (1,2,[(3,[-12],[4,4]),(3,[-12],[4,6]),(3,[-12],[4,8]),(3,[-12],[6,4]),(3,[-12],[6,6]),(3,[-12],[8,4])],2356000653794881830912),
 (1,3,[(3,[-12],[4,4,4]),(3,[-12],[4,4,6]),(3,[-12],[4,6,4]),(3,[-12],[6,4,4])],56358560858112),
 (1,4,[(3,[-12],[4,4,4,4])],-3072),
 (2,1,[(6,[-12,-12],[8]),(6,[-12,-12],[12]),(9,[-12,-12],[12]),(3,[-12,12],[8]),(3,[-12,12],[12]),(6,[-12,12],[12])],-9158036797830625244172464947200),
 (2,2,[(6,[-12,-12],[8,8]),(6,[-12,-12],[8,12]),(9,[-12,-12],[12,12]),(3,[-12,12],[8,8])],-112190507323565801472),
 (2,3,[(6,[-12,-12],[8,8,8])],73728),
 (3,1,[(9,[-12,-12,-12],[12]),(6,[-12,-12,12],[12]),(6,[-12,12,-12],[12]),(6,[12,-12,-12],[12])],-7667519984894950244352),
 (3,2,[(9,[-12,-12,-12],[12,12])],-248832)]

def subsetSums : List Int → List Int
 | [] => [0]
 | x::xs => let t := subsetSums xs; t ++ t.map (x+·)

def safePair (x y : Int) : Bool := x == 0 || x == y || 2*x == 3*y || x == 2*y || x == 3*y

def safeRow (r : Row) : Bool := (subsetSums r.2.1).all fun s => r.2.2.all fun y => safePair (4*r.1+s) y

def comp : Nat → Nat → List (List Nat)
 | n, 0 => if n == 0 then [[]] else []
 | n, k+1 => (List.range n).flatMap fun i => (comp (n-i-1) k).map ((i+1)::·)

def coeff (r : Row) (es : List Nat) : Int :=
  ((r.2.1.zip es).map fun (d,e) => (r.1+d)^e-r.1^e).foldl (·*·) 1 *
  ((r.2.2.zip (es.drop r.2.1.length)).map fun (y,e) => y^e).foldl (·*·) 1

def det : Nat → List (List Int) → Int
 | 0, _ => 1
 | _+1, [] => 0
 | n+1, row::rest => ((List.range row.length).map fun j =>
    ((-1 : Int)^j) * row[j]! * det n (rest.map fun t => t.take j ++ t.drop (j+1))).foldl (·+·) 0

def test (t : Table) : Bool :=
 let (a,b,rows,w) := t
 let es := comp 5 (a+b)
 rows.length == es.length && rows.all (fun r => r.2.1.length == a && r.2.2.length == b && safeRow r) &&
 w != 0 && det rows.length (rows.map fun r => es.map (coeff r)) == w

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_safe_recovery : tables.all test = true := by decide

-- All ratios of distinct elements of F in increasing order.
-- F = {1,3/2,2,3}; represented as {2,3,4,6}.
def F : List Int := [2,3,4,6]
def ratios : List (Int × Int) := F.flatMap fun x => (F.filter (x<·)).map fun y => (y,x)
def crossEq (p q : Int × Int) : Bool := p.1*q.2 == q.1*p.2

theorem atMostTwoOverlap : ratios.all (fun r => (ratios.filter (crossEq r)).length <= 2) = true := by decide

#print axioms exact_safe_recovery
#print axioms atMostTwoOverlap
end SevenPointPrivate3
