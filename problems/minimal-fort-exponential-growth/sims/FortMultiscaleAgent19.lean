import Std

/-! Exact rational arithmetic certificate for the finite row policies and tails.
    The all-order probabilistic proof remains in the companion manuscript. -/
namespace FortMultiscaleAgent19
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def asRat (k : Nat) : Rat := (Int.ofNat k : Rat)
def choose2 (k : Nat) : Nat := k * (k-1) / 2

def q1 (b : Rat) (d : Nat) : Rat :=
  let p := 1-b
  let a := b / asRat d
  p + a*p/(p+b/asRat (d+1))
def q2 (b : Rat) (d : Nat) : Rat :=
  let p := 1-b
  let a := b / asRat d
  let low := p+a*2*p/(2*p+a)
  p+a-a*a/(p+a+low)
def u1 (b : Rat) (d : Nat) : Rat := min 1 (q1 b d / b)
def u2 (b : Rat) (d : Nat) : Rat := min 1 (q2 b d / b)

structure Params where
  b : Rat
  lf : Rat
  lb : Rat

def weighted : Params := ⟨551/1000, 976/1000, 976/1000⟩
def graph : Params := ⟨555/1000, 9714/10000, 968/1000⟩

-- L candidate count, u lower bound on skip ratio, W reveal scaling.
structure RowType where
  L : Nat
  u : Rat
  W : Rat

def wscale (P : Params) (k e : Nat) : Rat := P.b^k * (P.lf/P.lb)^e

def types (P : Params) (isGraph : Bool) (k t l : Nat) (cf : Bool) : List RowType :=
  let d := k-t+1
  let x := u1 P.b d
  let y := u2 P.b d
  let w := wscale P k
  let raw := if isGraph then
    if t == 2 then
      if cf then [⟨choose2 (k-1),y*y,w (k-3)⟩, ⟨k-1,x,w (k-2)⟩]
      else [⟨choose2 k,y*y,w (k-2)⟩]
    else if cf then [⟨k-1,y,w (k-2)⟩, ⟨1,y,w (k-1)⟩]
    else [⟨k,y,w (k-1)⟩]
  else if t == 2 then [⟨choose2 l,y*y,w 0⟩, ⟨l*(k-l),x,w 0⟩]
  else [⟨k,y,w 0⟩]
  raw.filter (fun r => r.L != 0)

def rowOK (P : Params) (isGraph : Bool) (k t l : Nat) (cf : Bool) : Bool :=
  let lam := if !isGraph || cf then P.lf else P.lb
  let ts := types P isGraph k t l cf
  let ss := [lam,1] ++ (ts.map (fun r => lam/r.u)).filter (fun s => decide (lam ≤ s ∧ s ≤ 1))
  ss.any (fun s => decide (s + (ts.map (fun r => asRat r.L*r.W*max 0 (lam-s*r.u))).foldl (·+·) 0 ≤ 1))

def finiteChecks : Bool := (List.range 20).all (fun i =>
  let k := i+1
  rowOK weighted false k 1 k false &&
  (k < 2 || (List.range (k+1)).all (fun l => rowOK weighted false k 2 l false)) &&
  rowOK graph true k 1 k false && rowOK graph true k 1 (k-1) true &&
  (k < 2 || (rowOK graph true k 2 k false && rowOK graph true k 2 (k-1) true)))

def tailOK (P : Params) (target : Rat) : Bool :=
  let beta := P.b*P.lf/P.lb
  decide (0 < P.lb ∧ P.lb ≤ P.lf ∧ P.lf ≤ 1 ∧ 0 < P.b ∧ P.b < 1 ∧
    beta*22/20 ≤ 1 ∧ beta*22/21 ≤ 1 ∧
    max (asRat (choose2 21)*beta^21) (21*beta^21) ≤ 1/P.lf-1 ∧
    18/10 < 1/(P.b*P.lf) ∧ 1/(P.b*P.lf) < target)

theorem finite_certificate : finiteChecks = true := by decide +kernel
theorem tail_certificate : (tailOK weighted (186/100) && tailOK graph (1855/1000)) = true := by decide +kernel

#print axioms finite_certificate
#print axioms tail_certificate
end FortMultiscaleAgent19
