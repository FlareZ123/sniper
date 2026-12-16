import Std

set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MedialTerminalBudget122

-- All numbers are natural. Each capacity is a bound on ordered pairs.
def singletonBad (r f : Nat) : Bool :=
  if 1 <= f && f <= r then
    let d := 2*r+1-f
    let q := d/f
    let k := d%f
    f*q*(q-1)+2*q*k <= (r-f)*(r-f-1)
  else false

theorem singleton_through_15 :
    ((List.range 16).any fun r =>
       (List.range 16).any (singletonBad r)) = false := by decide

-- A terminal group of size t is at most s when t>1; t=1 is
-- always allowed, even for s=0. For the outside-domain case,
-- at least t inputs in the grade-one group spend the shift budget.
def capOutside (s upper : Nat) : Nat :=
  ((List.range (min (max 1 s) upper + 1)).map fun t =>
    (t-1)*(s-t)).foldl max 0

def capInside (s : Nat) : Nat := s*(s-1)

def pairBad (r f g c : Nat) (comparable : Bool) : Bool :=
  if 1 <= f && f <= g && g <= r && 1 <= c && c <= f &&
      (if comparable then c == f && f < g else c < f) then
    let d := 2*r+1-f-g+c
    let b1 := capOutside (r-f) g
    let b2 := if comparable then capInside (r-g) else capOutside (r-g) f
    ((List.range (d+1)).any fun m =>
      c <= m && m*(m-c) <= c*b1 && d*(d-m) <= m*b2)
  else false

def pairBadAt (r : Nat) : Bool :=
  (List.range (r+1)).any fun f =>
  (List.range (r+1)).any fun g =>
  (List.range (r+1)).any fun c =>
    pairBad r f g c false || pairBad r f g c true

theorem pair_through_10 :
    ((List.range 11).any pairBadAt) = false := by decide

#print axioms singleton_through_15
#print axioms pair_through_10
end MedialTerminalBudget122
