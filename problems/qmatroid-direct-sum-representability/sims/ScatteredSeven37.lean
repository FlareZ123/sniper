import Std
/- Degree-seven arithmetic, low digit first, F4 = F2[u]/(u^2+u+1). -/
def sc (q a i : Nat) : Nat := a / q^i % q
def sa (q a b : Nat) : Nat := if q == 4 then a ^^^ b else (a+b)%q
def sm (q a b : Nat) : Nat :=
  if q == 4 then
    (if b%2 == 1 then a else 0) ^^^ (if b/2 == 1 then (2*a) ^^^ (if a/2 == 1 then 7 else 0) else 0)
  else a*b%q
def sn (q a : Nat) : Nat := if q == 4 then a else (q-a)%q
def si (q a : Nat) : Nat := if q == 4 && a > 1 then 5-a else a
def va (q a b d : Nat) : Nat := Id.run do
  if q == 4 then return a ^^^ b
  let mut x := a
  let mut y := b
  let mut p := 1
  let mut r := 0
  for _ in [:d] do
    r := r + sa q (x%q) (y%q)*p
    p := p*q
    x := x/q
    y := y/q
  return r
def vs (q a b d : Nat) : Nat := Id.run do
  let mut x := a
  let mut p := 1
  let mut r := 0
  for _ in [:d] do
    r := r + sm q (x%q) b*p
    p := p*q
    x := x/q
  return r
def vsub (q a b d : Nat) : Nat := va q a (vs q b (sn q 1) d) d
def fm (q p a b : Nat) : Nat := Id.run do
  let mut r := 0
  let mut x := a
  for j in [:7] do
    r := va q r (vs q x (sc q b j) 7) 7
    let c := sc q x 6
    x := va q (q*x % q^7) (vs q p (sn q c) 7) 7
  return r
def fr (q : Nat) (rows : Array Nat) : Nat := Id.run do
  let mut piv := Array.replicate 21 0
  let mut r := 0
  for v in rows do
    let mut x := v
    for j in [:21] do
      let a := sc q x j
      if a != 0 then
        if piv[j]! == 0 then
          piv := piv.set! j (vs q x (si q a) 21)
          r := r+1
          break
        else x := vsub q x (vs q piv[j]! a 21) 21
  return r
def pack (q : Nat) (x : Nat × Nat × Nat) : Nat := x.1 + q^7*x.2.1 + q^14*x.2.2
def trans (q p l : Nat) (x : Nat × Nat × Nat) : Nat := pack q (fm q p l x.1, fm q p l x.2.1, fm q p l x.2.2)
def fpow (q p a e : Nat) : Nat := Id.run do
  let mut x := a
  let mut k := e
  let mut z := 1
  for _ in [:16] do
    if k % 2 == 1 then z := fm q p z x
    x := fm q p x x
    k := k / 2
    if k == 0 then break
  return z
def check (q p : Nat) (bs : Array (Nat × Nat × Nat)) : Bool := Id.run do
  let base := bs.map (pack q)
  if fr q base != 10 then return false
  let mut seen := Array.replicate (q^7) false
  let mut n := 0
  for l in [q:q^7] do
    if seen[l]! then continue
    if fr q (base ++ bs.map (trans q p l)) != 20 then return false
    n := n+1
    for c in [:q+1] do
      let a := if c == q then l else fpow q p (va q l c 7) (q^7-2)
      for s in [1:q] do
        for t in [:q] do
          seen := seen.set! (va q (vs q a s 7) t 7) true
  return n == (q^7-q)/(q*(q*q-1)) && (List.range (q^7-q)).all (fun i => seen[i+q]!)
def polyRem (q a b d : Nat) : Nat := Id.run do
  let mut r := a
  for k in [:8-d] do
    let i := 7-k
    r := vsub q r (q^(i-d)*vs q b (sc q r i) (d+1)) 8
  return r
def irred (q p : Nat) : Bool := Id.run do
  for d in [1:4] do
    for i in [:q^d] do
      if polyRem q (q^7+p) (q^d+i) d == 0 then return false
  return true
def b3 : Array (Nat × Nat × Nat) := #[(1,927,581),(3,1197,1538),(9,1602,1043),(27,306,2140),(81,1341,244),(243,126,2095),(729,2025,1723),(0,505,1604),(0,957,1965),(0,873,2003)]
def b4 : Array (Nat × Nat × Nat) := #[(1,14896,10156),(4,11424,549),(16,384,13431),(64,10912,2493),(256,15056,11762),(1024,4288,15737),(4096,2368,15943),(0,1745,3590),(0,6260,2223),(0,10768,4593)]
set_option maxHeartbeats 0 in
theorem irreducible3 : irred 3 16 = true := by native_decide
set_option maxHeartbeats 0 in
theorem irreducible4 : irred 4 5 = true := by native_decide
set_option maxHeartbeats 0 in
theorem scattered3 : check 3 16 b3 = true := by native_decide
set_option maxHeartbeats 0 in
theorem scattered4 : check 4 5 b4 = true := by native_decide
theorem counts : 3^7-3 = 2184 ∧ 4^7-4 = 16380 ∧ 2*10+1=3*7 := by decide
#print axioms irreducible3
#print axioms irreducible4
#print axioms scattered3
#print axioms scattered4
#print axioms counts
