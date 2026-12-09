import Std

namespace PolygonEhrhartSigns

-- Transparent rational arithmetic (all denominators used below are positive).
abbrev Q := Int × Nat

def norm (a : Int) (b : Nat) : Q :=
  let g := Nat.gcd a.natAbs b
  (a / Int.ofNat g,b/g)
def nat (n : Nat) : Q := (Int.ofNat n,1)
def int (n : Int) : Q := (n,1)
def neg (a : Q) : Q := (-a.1,a.2)
def absQ (a : Q) : Q := (Int.ofNat a.1.natAbs,a.2)
def add (a b : Q) : Q := norm (a.1 * Int.ofNat b.2 + b.1 * Int.ofNat a.2) (a.2*b.2)
def sub (a b : Q) : Q := add a (neg b)
def mul (a b : Q) : Q := norm (a.1*b.1) (a.2*b.2)
def div (a b : Q) : Q := norm (a.1 * Int.ofNat b.2 * (if b.1<0 then -1 else 1)) (a.2*b.1.natAbs)
def pow (a : Q) (n : Nat) : Q := (a.1^n,a.2^n)
def lt (a b : Q) : Bool := decide (a.1 * Int.ofNat b.2 < b.1 * Int.ofNat a.2)
def le (a b : Q) : Bool := !(lt b a)
local infixl:65 " +q " => add
local infixl:65 " -q " => sub
local infixl:70 " *q " => mul
local infixl:70 " /q " => div
local infixr:80 " ^q " => pow
local infix:50 " <q " => lt
local infix:50 " <=q " => le

def factorial (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

-- [a^(2q)] a/(2 sinh(a/2)), via the convolution inverse.
def signedWs (N : Nat) : List Q :=
  (List.range N).foldl (fun ws q0 =>
    let q := q0+1
    let b := neg ((List.range q).foldl (fun s i0 =>
      let i := i0+1
      s +q ws.getD (q-i) (0,1) /q nat (4^i*factorial (2*i+1))) (0,1))
    ws ++ [b]) [(1,1)]

def base (ws : List Q) (odd : Bool) (q : Nat) : Q :=
  (if odd then (5,2) else int (1-Int.ofNat (2 * q))) *q ws.getD q (0,1)

def H (ws : List Q) (odd : Bool) (q : Nat) : Q :=
  if q = 0 then base ws odd q else
    let p := if odd then 2 * q-1 else 2 * q-2
    base ws odd q +q (nat 2 *q ((1,2) ^q p) +q ((3,2) ^q p)) /q nat (factorial p)

def majorant (q r : Nat) : Q :=
  let n := q+1
  let j := n-r
  let den := (List.range r).foldl (fun a h => a * (2*(j+h+1)-1)) (factorial r)
  let sharp := (List.range r).foldl (fun a h =>
    a *q (nat j /q nat 3 +q nat h) /q nat (j+h)) (1,1)
  (5,4) *q ((5,16) ^q r) *q sharp /q nat den

def tail (ws : List Q) (odd : Bool) (q : Nat) : Q :=
  (List.range q).foldl (fun s r0 =>
    let r := r0+1
    s +q majorant q r *q absQ (H ws odd (q-r) /q H ws odd q)) (0,1)

def finiteChecks : Bool :=
  let ws := signedWs 23
  [true,false].all (fun odd =>
    (List.range 13).all (fun q => (0,1) <q H ws odd q && absQ (H ws odd q) <=q nat 4000 *q absQ (base ws odd q)) &&
    ((0,1) <=q H ws odd 13 -q base ws odd 13 && H ws odd 13 -q base ws odd 13 <q absQ (base ws odd 13) /q nat 3) &&
    (List.range 11).all (fun q0 =>
      let q := q0+13
      tail ws odd q <q (3,4) &&
      (if odd then (if q%2=1 then H ws odd q <q (0,1) else (0,1) <q H ws odd q)
        else (if q%2=0 then H ws odd q <q (0,1) else (0,1) <q H ws odd q))))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_tail_checks : finiteChecks = true := by decide

set_option maxRecDepth 100000 in
theorem geometric_tail_bound :
  let rho : Q := (25,98)
  ((16,9) *q rho /q ((1,1) -q rho) +q (16000,3) *q (rho ^q 12) /q ((1,1) -q rho) <q (2,3)) = true := by decide

#print axioms finite_tail_checks
#print axioms geometric_tail_bound

end PolygonEhrhartSigns
