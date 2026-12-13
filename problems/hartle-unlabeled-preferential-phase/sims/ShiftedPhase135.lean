import Std.Tactic

/- Integer certificate of killed birth-death resolvent bounds.
   B/q is the shift b and S/q is the discount s, N is the truncation.
   An affine state (a,c,d) represents (a+c*uPrevious)/d. -/
structure Aff where
  a : Int
  c : Int
  d : Int
  deriving Repr

def epsNum (B q : Int) (N : Nat) : Int := B^N * ((Int.ofNat N+1)*q+B)
def epsDen (B q : Int) (N : Nat) : Int :=
  ((Int.ofNat N+1)*q) * (List.range N).foldl (fun z i => z*((Int.ofNat i+1)*q+B)) 1

def boundary (B S q : Int) (N : Nat) (lower : Bool) : Aff :=
  if lower then
    let n := epsNum B q N
    let d := epsDen B q N
    ⟨B*(d-n), 0, S*d⟩
  else ⟨B,0,S⟩

def step (B S q : Int) (j : Nat) (v : Aff) : Aff :=
  let x := Int.ofNat j*q+B
  ⟨B*v.d+x*v.a, B*v.d, (S+Int.ofNat j*q+2*B)*v.d-x*v.c⟩

def elim (B S q : Int) (N : Nat) (lower : Bool) : Aff × Bool :=
  ((List.range (N-1)).reverse).foldl (fun (v,ok) i =>
    let w := step B S q (i+1) v
    (w,ok && decide (0<w.d))) (boundary B S q N lower, decide (0<(boundary B S q N lower).d))

def res (B S q : Int) (N : Nat) (lower : Bool) : Int × Int × Bool :=
  let (v,ok) := elim B S q N lower
  let d := (S+B)*v.d-B*v.c
  (v.a*(S+B),d,ok && decide (0<d))

def aboveOne (B S q : Int) (N : Nat) : Bool :=
  let (n,d,ok) := res B S q N true
  ok && decide (n>d) && decide (epsNum B q N < epsDen B q N)

def belowOne (B S q : Int) (N : Nat) : Bool :=
  let (n,d,ok) := res B S q N false
  ok && decide (n<d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem critical_b_lower : belowOne 12068720546 10000000000 10000000000 20 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem critical_b_upper : aboveOne 12068720547 10000000000 10000000000 20 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem alpha1_lower : aboveOne 10000000000 8385607093 10000000000 20 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem alpha1_upper : belowOne 10000000000 8385607094 10000000000 20 = true := by decide

#print axioms critical_b_lower
#print axioms critical_b_upper
#print axioms alpha1_lower
#print axioms alpha1_upper
