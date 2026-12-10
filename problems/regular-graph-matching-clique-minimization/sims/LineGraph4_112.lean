import Std

/- Root-envelope coefficient certificate for the depth-eight path recurrence.
   Each row specifies one inverse message: (multiplicity, previous row index).
   This checks the 15 final inequalities; path-state exhaustion and dominance
   pruning are certified by the companion exact integer-polynomial script. -/
namespace LineGraph4_112
abbrev P := List Int

def padd : P → P → P
  | [], b => b
  | a, [] => a
  | a :: as, b :: bs => (a+b) :: padd as bs

def pscale (c : Int) (a : P) : P := a.map (c * ·)
def psub (a b : P) : P := padd a (pscale (-1) b)
def pmul : P → P → P
  | [], _ => []
  | a :: as, b => padd (pscale a b) (0 :: pmul as b)

structure RP where
  num : P
  den : P

def zero : RP := ⟨[],[1]⟩
def one : RP := ⟨[1],[1]⟩
def radd (a b : RP) : RP :=
  if a.num.isEmpty then b
  else if a.den == b.den then ⟨padd a.num b.num,a.den⟩
  else ⟨padd (pmul a.num b.den) (pmul b.num a.den), pmul a.den b.den⟩
def scale (k : Int) (a : RP) : RP := ⟨pscale k a.num,a.den⟩
def msg (a : RP) : RP := ⟨a.den,padd a.den (0 :: a.num)⟩
def row (old : List RP) (spec : List (Int × Nat)) : RP :=
  if spec.isEmpty then one else
  msg (spec.foldl (fun acc (k,i) => radd acc (scale k (old[i]?.getD one))) zero)

def table : List (List (Int × Nat)) := [
 [], [(2,0)], [(1,1)], [(2,1)], [(1,2),(2,3)], [(2,4)],
 [(1,2),(1,3)], [(3,0)], [(1,1),(2,7)], [(1,3),(1,8)],
 [(1,6),(1,9)], [(1,5),(2,10)], [(2,11)], [(1,0),(1,2),(1,3)],
 [(1,6),(2,13)], [(2,14)], [(1,6)], [(2,2)], [(2,17)],
 [(2,16),(1,18)], [(1,15),(2,19)], [(1,12),(2,20)], [(4,21)],
 [(1,10),(1,14)], [(1,23),(2,19)], [(1,12),(2,24)], [(4,25)],
 [(1,12),(1,24),(1,20)], [(4,27)], [(3,25),(1,21)],
 [(2,25),(2,21)], [(1,25),(3,21)], [(3,27),(1,21)],
 [(2,27),(2,21)], [(1,27),(3,21)], [(1,27),(3,25)],
 [(2,27),(2,25)], [(3,27),(1,25)], [(1,27),(2,25),(1,21)],
 [(2,27),(1,25),(1,21)], [(1,27),(1,25),(2,21)]]

def evalTable : List RP := table.foldl (fun old spec => old ++ [row old spec]) []
def roots : List Nat := [22,26,28,29,30,31,32,33,34,35,36,37,38,39,40]
def coeffNonneg (p : P) : Bool := p.all (fun a => decide (0 ≤ a))
def coeffStrict (p : P) : Bool := coeffNonneg p && p.any (fun a => decide (0 < a))
def cert (i : Nat) : Bool :=
  let r := evalTable[i]?.getD zero
  coeffNonneg r.den && decide (0 < r.den.headD 0) &&
  coeffStrict (psub (pmul [1,6,3] r.den) (pmul [1,10,15] r.num))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem root_envelope : roots.all cert = true := by decide
#print axioms root_envelope
end LineGraph4_112
