import Std

/- Exact finite arithmetic checker. Coefficient digits are in base five.
   The rank criterion and the polynomial lifting argument are proved in prose. -/
def pc (a i : Nat) : Nat := a / 5^i % 5

def pscale (a k d : Nat) : Nat := Id.run do
  let mut r := 0
  let mut x := a
  let mut place := 1
  for _ in [:d] do
    r := r + (x % 5 * k % 5) * place
    x := x / 5
    place := place * 5
  return r

def padd (a b d : Nat) : Nat := Id.run do
  let mut r := 0
  let mut x := a
  let mut y := b
  let mut place := 1
  for _ in [:d] do
    r := r + ((x % 5 + y % 5) % 5) * place
    x := x / 5
    y := y / 5
    place := place * 5
  return r

def psub (a b d : Nat) : Nat := padd a (pscale b 4 d) d

def pinv (x : Nat) : Nat := if x == 2 then 3 else if x == 3 then 2 else x

def pd (p : Nat) : Nat := (List.range 15).foldl (fun j i => if pc p i != 0 then i else j) 0

def prem (a b : Nat) : Nat := Id.run do
  let d := pd b
  let mut r := a
  for k in [:15-d] do
    let j := 14-k
    r := psub r (5^(j-d) * pscale b (pc r j * pinv (pc b d) % 5) (d+1)) 15
  return r

def pgcd (a b : Nat) : Nat := Id.run do
  let mut x := a
  let mut y := b
  for _ in [:15] do
    if y == 0 then break
    let z := prem x y
    x := y
    y := z
  return pscale x (pinv (pc x (pd x))) 15

def pmul (a b p m : Nat) : Nat := Id.run do
  let mut r := 0
  let mut x := a
  for j in [:m] do
    r := padd r (pscale x (pc b j) m) m
    x := prem (5*x) p
  return r

def pfrob (a p m : Nat) : Nat :=
  let a2 := pmul a a p m
  pmul (pmul a2 a2 p m) a p m
def irreducibleCheck (p m : Nat) : Bool := Id.run do
  let mut y := 5
  for _ in [:m/2] do
    y := pfrob y p m
    if pgcd p (psub y 5 m) != 1 then return false
  return true

def frank (vs : Array Nat) (m : Nat) : Nat := Id.run do
  let mut piv := Array.replicate m 0
  let mut rank := 0
  for x in vs do
    let mut r := x
    for j in [:m] do
      let a := pc r j
      if a != 0 then
        if piv[j]! == 0 then
          piv := piv.set! j (pscale r (pinv a) m)
          rank := rank+1
          break
        else
          r := psub r (pscale piv[j]! a m) m
  return rank

def lincomb (bs : Array Nat) (u m : Nat) : Nat := Id.run do
  let mut r := 0
  for j in [:bs.size] do
    r := padd r (pscale bs[j]! (pc u j) m) m
  return r

def translations (b n p : Nat) : Array Nat := Id.run do
  let mut vs := #[]
  let mut r := b
  for _ in [:n] do
    vs := vs.push r
    r := prem (5*r) p
  return vs

-- RREF two-plane bases (row pivots are the largest nonzero coordinates).
def projectivePairs : Array (Nat × Nat) := Id.run do
  let mut pairs := #[]
  for hi in [1:4] do
    for lo in [:hi] do
      for s in [:5^lo] do
        let b := 5^lo+s
        for t in [:5^(hi-1)] do
          -- Insert a zero digit at the lower pivot to get reduced echelon form.
          let c := 5^hi + t % 5^lo + 5^(lo+1)*(t / 5^lo)
          pairs := pairs.push (b,c)
  return pairs

def witnessCheck (n p : Nat) (bs : Array Nat) : Bool := Id.run do
  let m := 2*n+1
  if frank bs m != 4 then return false
  for (u,v) in projectivePairs do
    let b := lincomb bs u m
    let c := lincomb bs v m
    if frank (translations b n p ++ translations c n p) m != 2*n then return false
  return true

def p5 : Nat := 60323901
def b5 : Array Nat := #[1,3820,16030,80750]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem planeCount : (List.range 4).foldl (fun s hi => s + (List.range hi).foldl (fun t lo => t + 5^lo * 5^(hi-1)) 0) 0 = 806 := by decide

theorem planeCountNative : projectivePairs.size = 806 := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem irreducible5 : irreducibleCheck p5 11 = true := by native_decide

set_option maxHeartbeats 0 in
theorem witness5 : witnessCheck 5 p5 b5 = true := by native_decide

#print axioms planeCount
#print axioms planeCountNative
#print axioms irreducible5
#print axioms witness5

def p6 : Nat := 1897770727
def b6 : Array Nat := #[1,16910,83640,399235]
set_option maxHeartbeats 0 in
theorem irreducible6 : irreducibleCheck p6 13 = true := by native_decide
set_option maxHeartbeats 0 in
theorem witness6 : witnessCheck 6 p6 b6 = true := by native_decide
#print axioms irreducible6
#print axioms witness6
