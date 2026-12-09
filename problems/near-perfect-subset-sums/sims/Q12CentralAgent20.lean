import Std
namespace Q12A20Central

structure Block where
  highPlus : Nat
  carries0 : Nat
  carries1 : Nat
  out0 : Nat
  out1 : Nat
  deriving Inhabited, Repr

def digitRun (x c fuel : Nat) : Nat × Nat :=
  match fuel with
  | 0 => (0,c)
  | f+1 =>
    let c' := if 2*(x%3)+c>=3 then 1 else 0
    let (v,d) := digitRun (x/3) c' f
    (v+c',d)

def highDigitPlus (x : Nat) : Nat := Id.run do
  let mut h := 0
  let mut z := x
  for i in [0:9] do
    if z%3==2 then h:=i+1
    z:=z/3
  return h

def block (x : Nat) : Block :=
  let (v0,c0):=digitRun x 0 9
  let (v1,c1):=digitRun x 1 9
  ⟨highDigitPlus x,v0,v1,c0,c1⟩

def blocks : Array Block := (Array.range 19683).map block

def twice (a : Array Nat) : Array Nat := Id.run do
  let mut b := #[]
  let mut c := 0
  for x in a do
    let z := 2*x+c
    b := b.push (z%19683)
    c:=z/19683
  if c>0 then b:=b.push c
  return b

def minusOne (a : Array Nat) : Array Nat := Id.run do
  let mut b := #[]
  let mut borrow := true
  for x in a do
    if borrow then
      if x==0 then b:=b.push 19682 else
        b:=b.push (x-1);borrow:=false
    else b:=b.push x
  return b

def powers (L : Nat) : Array (Array Nat) := Id.run do
  let mut a := #[1]
  let mut out := #[a]
  for _ in [0:L] do
    a:=twice a;out:=out.push a
  return out

def test3 (table : Array Block) (a b : Array Nat) (res2 : Bool) : Bool := Id.run do
  let mut carry := 0
  let mut dc := 0
  let mut v := 0
  let mut h := 0
  for i in [0:max a.size b.size+1] do
    let z := carry+a.getD i 0+b.getD i 0
    carry:=z/19683
    let w := table[z%19683]!
    if w.highPlus>0 then
      if !res2 then return false
      h:=9*i+w.highPlus
    v:=v+(if dc==0 then w.carries0 else w.carries1)
    dc:=if dc==0 then w.out0 else w.out1
  return h<=v

def ternaryCandidates (Lmax : Nat) : Array (Nat × Nat) := Id.run do
  let table := blocks
  let p := powers Lmax
  let q := p.map minusOne
  let mut out := #[]
  for L in [1:Lmax+1] do
    for j in [0:L+1] do
      if test3 table p[L]! q[j]! (L%2!=j%2) then out:=out.push (L,j)
  return out

def primePass (r p : Nat) : Bool := Id.run do
  let mut n := r
  let mut h := 0
  let mut v := 0
  let mut c := 0
  for i in [0:r.log2+1] do
    let d:=n%p
    if 2*d>=p then h:=i+1
    c:=if 2*d+c>=p then 1 else 0
    v:=v+c
    n:=n/p
  return h<=v

def centralRemaining (Lmax : Nat) : List Nat :=
  ((ternaryCandidates Lmax).toList.map (fun (l,j) => 2^l+2^j-1)).filter
    (fun r => [5,7,11,13].all (primePass r))

theorem analyticConstants : (12013 > 2*6000) ∧
    (6^12*25 > 5^12*147) ∧ (647^11 < 2^103) ∧ (20^24 < 2^109) ∧
    (5*400000 > 37+4*400000) ∧ (6*4+2 < 32) := by decide

-- Independent finite prefix (L<=60); full 1838-range replay is C++.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem prefixCentralSieve : centralRemaining 60 = [2,3,4,5,8,9,11,23,32,39] := by native_decide

#print axioms analyticConstants
#print axioms prefixCentralSieve
end Q12A20Central
