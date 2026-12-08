import Std
import Std.Tactic

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def ram3 (x : Int) : Int := if x % 3 == 0 then 2 else -1

def cF (x : Int) : Int :=
  match x % 6 with
  | 0 => 0
  | 1 => -3
  | 2 => 4
  | 3 => -3
  | 4 => 0
  | _ => 1

structure CertRow where
  kind : Int
  b : Int
  qr : Int
  sr : Int
  d : Int
  v : Int
  n : Int
  deriving DecidableEq, Repr

def makeRow (kind b qr sr : Int) : CertRow := Id.run do
  let e := qr % 3
  let r := (qr + sr - b) % 3
  let d := if kind == 0 then (if sr % 2 == 0 then -3 else 3)
           else cF (qr+sr-r) - cF (sr-r)
  let a := if kind == 0 && e == 2 then 1 else -1
  let r' := (b+1)%3
  let B := if kind == 0 then a
           else if e == 1 then -1 else 1-r'-(sr-r')%3
  let v := a*(d-4*B)
  let A := kind
  let Y := 1-kind
  let Z : Int := 2
  let r0 := (qr+sr-2)%3
  let r1 := (sr-1)%3
  let r2 := (sr-2)%3
  let R0 := ram3 (b-Y-Z)
  let R12 := ram3 (b-Y-Z-(qr-1)*Y) + ram3 (b-Y-Z-(qr-1)*Z)
  let R3 := ram3 (b-Y-Z-qr*A)
  let n := -v*(v+4)*(v+8) + 16*(v+4*(1-r0))*R0
      - 16*(v+4*(2-r1))*R12 - 16*(v+4*(1-r2))*R3 + 48*d
  return ⟨kind,b,qr,sr,d,v,n⟩

def rows : List CertRow :=
  [(0,0),(1,0),(1,1),(1,2)].flatMap fun (kind,b) =>
    [1,5].flatMap fun qr => (List.range 6).map fun sr =>
      makeRow kind b qr (Int.ofNat sr)

theorem rows_length : rows.length = 48 := by decide

theorem row_bounds :
    rows.all (fun r => r.n != 0 && r.n.natAbs <= 887 &&
                          r.v >= -11 && r.v <= 3) = true := by decide

theorem candidate_window (q s v : Int) (hq : 5 <= q)
    (hs : 0 <= s) (hsk : 2*s <= q-3) (hv : -11 <= v ∧ v <= 3) :
    -q < 4*s-v ∧ 4*s-v <= 3*q := by omega

def candidatesFor (r : CertRow) : List (Int × Int × Int × Int) :=
  (List.range (r.n.natAbs+1)).flatMap fun qn =>
    let q := Int.ofNat qn
    if q >= 5 && q%6 == r.qr && r.n%q == 0 then
      (List.range 4).filterMap fun j =>
        let t := r.v + Int.ofNat j*q
        let s := t/4
        if t >= 0 && t%4 == 0 && 2*s <= q-3 && s%6 == r.sr
        then some (q,s,r.kind,r.b) else none
    else []

def candidates : List (Int × Int × Int × Int) :=
  rows.flatMap candidatesFor

theorem finite_candidates : candidates = [(19,2,1,2),(5,1,1,2)] := by decide

def countRes (L r : Int) : Int := max 0 ((L-r)/3+1)

def slopeCount (q s kind b rho : Int) : Int :=
  (List.range (q-1).toNat).foldl (fun acc un =>
    let u := Int.ofNat un + 1
    let t := rho*u%q
    let L := min (q-1) (q+s-t-u)
    if t == 0 || L < 0 then acc else
      if kind == 0 then
        if (t-u)%3 == b then acc+L+1 else acc
      else acc+countRes L ((u+b)%3)) 0

theorem residual_19 :
    slopeCount 19 2 1 2 1 = 37 ∧ slopeCount 19 2 1 2 2 = 33 := by decide

-- Exact block-count arithmetic for the order-15 exceptional residue.
def subsetsOfSize : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | a::as, k+1 => (subsetsOfSize as k).map (fun S => a::S) ++ subsetsOfSize as (k+1)

def blockCount (a x : Nat) : Nat :=
  ((subsetsOfSize ((List.range 15).filter (fun y => y != 0 && y != a)) 6).filter
    (fun S => S.sum % 15 == x)).length

theorem residual_15_a1 :
    [2,5,8,11,14].map (blockCount 1) = [115,114,114,113,114] := by decide

theorem residual_15_a5 :
    [1,4,7,10,13].map (blockCount 5) = [114,114,114,114,114] := by decide

theorem residual_15_divisibility :
    ([115,114,114,113,114] : List Nat).all (fun n => n%26 != 0) = true := by decide

#print axioms rows_length
#print axioms row_bounds
#print axioms candidate_window
#print axioms finite_candidates
#print axioms residual_19
#print axioms residual_15_a1
#print axioms residual_15_a5
#print axioms residual_15_divisibility
