import Init
/-! Exact rational verification of Agent10 Gao endpoint curvature certificate.
Lean 4.36.0-rc2: all proofs use kernel reduction (decide +kernel).
Analytic links remain mathematical, not fully formalized. -/
private def series (t : Rat) : Rat :=
  (List.range 18).foldl (fun acc j => acc + 2 * t ^ (2*j+1) / (2*j+1 : Nat)) 0
private def upperTail (t : Rat) : Rat := 2*t^37/(37*(1-t*t))
private def normalize (x : Rat) : Int × Rat :=
  (List.range 10).foldl (fun p _ =>
    if p.2 >= 2 then (p.1+1,p.2/2)
    else if p.2 < 1 then (p.1-1,p.2*2)
    else p) (0,x)
private def logBounds (x : Rat) : Rat × Rat := Id.run do
  let (k,y) := normalize x
  let a := series (1/3)
  let b := a + upperTail (1/3)
  let t := (y-1)/(y+1)
  let c := series t
  let d := c + upperTail t
  if k >= 0 then return (k*a+c,k*b+d)
  else return (k*b+c,k*a+d)
private def fLo (x : Rat) : Rat :=
  let (l,u) := logBounds x
  (2*l-u*u)/(x*x)
private def fHi (x : Rat) : Rat :=
  let (l,u) := logBounds x
  (2*u-l*l)/(x*x)
private def finiteLo (q : Rat) : Rat :=
  (List.range 16).foldl (fun s i => s + fLo (q+(Rat.ofInt (Int.ofNat i)))) 0
private def finiteHi (q : Rat) : Rat :=
  (List.range 16).foldl (fun s i => s + fHi (q+(Rat.ofInt (Int.ofNat i)))) 0
private def lower (q : Rat) : Rat :=
  let a := q+16
  let (l,u) := logBounds a
  finiteLo q-u*u/a+(2*l-u*u)/(a*a)
private def upper (q : Rat) : Rat :=
  let a := q+16
  let (l,_) := logBounds a
  finiteHi q-l*l/a
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check1 : (1:Rat)/30 < lower (3/2) := by decide +kernel

private def sqRange (l u c : Rat) : Rat × Rat :=
  let a := (l-c)^2
  let b := (u-c)^2
  ((if l <= c && c <= u then 0 else min a b), max a b)
private def ratioRange (gl gu a b : Rat) (p : Nat) : Rat × Rat :=
  (min (gl/a^p) (gl/b^p), max (gu/a^p) (gu/b^p))
private def interval (a b : Rat) (deriv : Bool) : Rat × Rat := Id.run do
  let l := (logBounds a).1
  let u := (logBounds b).2
  if deriv then
    let (sl,su) := sqRange l u (3/2)
    return ratioRange (2*(sl-5/4)) (2*(su-5/4)) a b 3
  else
    let (sl,su) := sqRange l u 1
    return ratioRange (1-su) (1-sl) a b 2
private def kppLower (a b : Rat) : Rat :=
  (List.range 32).foldl (fun s i => s +
    (interval (a+Rat.ofInt (Int.ofNat i)) (b+Rat.ofInt (Int.ofNat i)) true).1) 0
private def kppUpper (a b : Rat) : Rat := Id.run do
  let s := (List.range 32).foldl (fun t i => t +
    (interval (a+Rat.ofInt (Int.ofNat i)) (b+Rat.ofInt (Int.ofNat i)) true).2) 0
  let a0 := a+32
  let b0 := b+32
  let u := (logBounds b0).2
  return s + u*(u-2)/a0^2 + (interval a0 b0 true).2
private def kpIntervalLower (a b : Rat) : Rat := Id.run do
  let s := (List.range 32).foldl (fun t i => t +
    (interval (a+Rat.ofInt (Int.ofNat i)) (b+Rat.ofInt (Int.ofNat i)) false).1) 0
  let a0 := a+32
  let b0 := b+32
  let u := (logBounds b0).2
  return s-u*u/a0 + (interval a0 b0 false).1
private def kpIntervalUpper (a b : Rat) : Rat := Id.run do
  let s := (List.range 32).foldl (fun t i => t +
    (interval (a+Rat.ofInt (Int.ofNat i)) (b+Rat.ofInt (Int.ofNat i)) false).2) 0
  let a0 := a+32
  let b0 := b+32
  let l := (logBounds a0).1
  return s-l*l/b0

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check2 : kppLower 1 (5/4) > (1:Rat)/40 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check3 : kppUpper (3/2) 2 < -(1:Rat)/8 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check4 : (List.range 4).all (fun i =>
  kpIntervalLower (5/4 + (Rat.ofInt (Int.ofNat i))/16)
    (5/4 + (Rat.ofInt (Int.ofNat (i+1)))/16) > (1:Rat)/100) = true := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check5 : kpIntervalUpper (1/4) (1/2) < -(7:Rat) := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check6 : (List.range 4).all (fun i =>
  kpIntervalUpper (1/2 + (Rat.ofInt (Int.ofNat i))/8)
    (1/2 + (Rat.ofInt (Int.ofNat (i+1)))/8) < -(1:Rat)/20) = true := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check7 : upper 1 < -(1:Rat)/10 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check8 : lower (5/4) > (1:Rat)/16 := by decide +kernel
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem check9 : upper (7/4) < -(1:Rat)/40 := by decide +kernel
#print axioms check1
#print axioms check2
#print axioms check3
#print axioms check4
#print axioms check5
#print axioms check6
#print axioms check7
#print axioms check8
#print axioms check9
