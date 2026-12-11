import Std

namespace ConeObstruction30
-- A finite n=5 check complements the general combinatorial proof.
-- Decimal seat words have leading zeroes implicitly, sentinel 5.
def digits (p : Nat) : List Nat :=
  [p/10000%10,p/1000%10,p/100%10,p/10%10,p%10]
def encode (a b c : Nat) : Nat := 36*a+6*b+c
def views (p : Nat) : List Nat :=
  match digits p with
  | [a,b,c,d,e] => [encode 5 a b,encode a b c,encode b c d,encode c d e,encode d e 5]
  | _ => []
def h (p : Nat) : Nat :=
  match digits p with
  | [_,b,c,d,_] => if (b==0 && c==1)||(c==0 && d==1) then 1 else 0
  | _ => 0
def signedH (p : Nat) : Int :=
  let vs := views p
  (([encode 0 1 2,encode 0 1 3,encode 0 1 4].filter vs.contains).length : Int) -
  if vs.contains (encode 5 0 1) then 1 else 0
def perms5 : List Nat :=
  (List.range 5).flatMap fun a => (List.range 5).flatMap fun b =>
  (List.range 5).flatMap fun c => (List.range 5).flatMap fun d =>
  (List.range 5).filterMap fun e =>
  if [a,b,c,d,e].Nodup then some (10000*a+1000*b+100*c+10*d+e) else none

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem signedRepresentation : perms5.all (fun p => signedH p == Int.ofNat (h p)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem everyViewHasZero :
  let allV := perms5.flatMap views
  let zeroV := (perms5.filter (fun p => h p == 0)).flatMap views
  allV.all zeroV.contains = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem nonzero : h 20134 = 1 := by decide

#print axioms signedRepresentation
#print axioms everyViewHasZero
#print axioms nonzero
end ConeObstruction30
