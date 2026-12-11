import Std

namespace SagesTrade30
-- The decimal words below denote the five ordered labels 0,...,4.
-- Sentinel 5 is reserved for an absent neighbor.
def digits (p : Nat) : List Nat :=
  [p / 10000 % 10, p / 1000 % 10, p / 100 % 10, p / 10 % 10, p % 10]

def encode (a b c : Nat) : Nat := 36*a+6*b+c

def views (p : Nat) : List Nat :=
  match digits p with
  | [a,b,c,d,e] => [encode 5 a b, encode a b c, encode b c d, encode c d e, encode d e 5]
  | _ => []

def counts (ps : List Nat) : List Nat :=
  (List.range 216).map fun v => (ps.flatMap views).count v

def p4 : List Nat := [2341,10243,12034,20431]
def n4 : List Nat := [2431,10234,12043,20341]
def p6 : List Nat := [3142,4231,13240,14032,23041,24130]
def n6 : List Nat := [3241,4132,13042,14230,23140,24031]
def p15 : List Nat := [1324,1423,2341,2431,3241,10342,10432,12304,12403,13042,20314,20413,21340,21430,23140]
def n15 : List Nat := [1342,1432,2314,2413,3142,10324,10423,12340,12430,13240,20341,20431,21304,21403,23041]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trade4 : counts p4 = counts n4 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trade6 : counts p6 = counts n6 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trade15 : counts p15 = counts n15 := by decide

-- The endpoint four-cycle forces the same common pair histogram for
-- both constant classes, coordinatewise; this is integral, not modular.
theorem alternatingFourCycle (a b c d E F : Int)
    (h1 : a+b=E) (h2 : b+c=F) (h3 : c+d=E) (h4 : d+a=F) : E=F := by omega

-- Once two other interior slips are fixed, the whole histogram equals
-- the residual count plus the same degree-three anchor offset.
theorem commonOffset (x y z ep1 ep2 : Nat) :
    x+y+z+ep1+ep2 = (x+ep1+ep2)+(y+z) := by omega

#print axioms trade4
#print axioms trade6
#print axioms trade15
#print axioms alternatingFourCycle
#print axioms commonOffset
end SagesTrade30
