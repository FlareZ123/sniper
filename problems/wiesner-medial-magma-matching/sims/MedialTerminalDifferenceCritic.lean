import Std

set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MedialTerminalDifferenceCritic

def capOutside (s upper : Nat) : Nat :=
  ((List.range (min (max 1 s) upper + 1)).map fun t =>
    (t-1)*(s-t)).foldl max 0

def capInside (s : Nat) : Nat := s*(s-1)

-- The grade-one cosets lie in N_q \\ N_p or N_p \\ N_q, not just N_q or N_p.
def pairBad (r f g c : Nat) (comparable : Bool) : Bool :=
  if 1 <= f && f <= g && g <= r && 1 <= c && c <= f &&
      (if comparable then c == f && f < g else c < f) then
    let d := 2*r+1-f-g+c
    let b1 := capOutside (r-f) (g-c)
    let b2 := if comparable then capInside (r-g) else capOutside (r-g) (f-c)
    ((List.range (d+1)).any fun m =>
      c <= m && m*(m-c) <= c*b1 && d*(d-m) <= m*b2)
  else false

def pairBadAt (r : Nat) : Bool :=
  (List.range (r+1)).any fun f =>
  (List.range (r+1)).any fun g =>
  (List.range (r+1)).any fun c =>
    pairBad r f g c false || pairBad r f g c true

theorem pair_through_12 :
    ((List.range 13).any pairBadAt) = false := by decide

#print axioms pair_through_12
end MedialTerminalDifferenceCritic
