import Std

namespace NearHalf50

def F (a : Nat) : Nat := 1+(a+1)*(a+1)/4
def T (a : Nat) : Nat := a*(a+1)/2
def Q (c b : Nat) : Nat :=
  let t := c/b
  let r := c%b
  1+(b-r)*(F t-1)+r*(F (t+1)-1)
def prime (p : Nat) : Bool :=
  p>=2 && (List.range (Nat.sqrt p+1)).all (fun d => d<2 || p%d != 0)
def primes (h : Nat) : List Nat := (List.range (h+1)).filter (fun p => h%p=0 && prime p)
def ceildiv (x y : Nat) : Nat := (x+y-1)/y
def oddUp (q : Nat) : Nat := q+(if q%2=0 then 1 else 0)
def oddDown (q : Nat) : Nat := q-(if q%2=0 then 1 else 0)
def qmin (h lo : Nat) : Nat := if h%3=0 then oddUp lo else 6*((lo+2)/6)+3
def qmax (h hi : Nat) : Nat := if h%3=0 then oddDown hi else if hi<3 then 0 else 6*((hi-3)/6)+3

def basecap (h a : Nat) (ps : List Nat) : Nat :=
  if h=5 && a=2 then 2 else
  ps.foldl (fun b p => min b (if p=3 then h/3+1 else h/p*Nat.sqrt (4*p-5))) h

def zbound (h m c a : Nat) (ps : List Nat) : Nat :=
  ps.foldl (fun z l =>
    if l != 3 && m<8*(l-1) then z else
    let e := min c (if l=3 then (if h=3 && a>0 then 0 else 1) else l-2)
    max z (Q (c-e) ((h/l+1)/2)+e)) (Q c ((basecap h a ps+1)/2))

def origin (h s m q : Nat) (hp : Bool) : Nat :=
  let A := min s (Nat.sqrt (4*min (h-1) ((F m-1)/q)-1)-1)
  if hp then min A ((Nat.sqrt (8*h-15)-1)/2) else A

def worstz (h s m A : Nat) (ps : List Nat) : Nat :=
  let z := zbound h m (s-A) A ps
  if h=5 && A=2 then min z (zbound h m (s-A) 0 ps) else z

def invcredit (h a : Nat) : Nat :=
  (List.range (h+1)).foldl (fun acc d =>
    if d<=1 || h%d != 0 || 2^a<=d/2 then acc else
    let r := (d/2).log2+1
    let B := max ((d+1)/2) (max (if prime d then T r+1 else 0) (if r>=3 then r+4 else 0))
    min acc (h/d*B)) (h+1)
def oc (_h a : Nat) (hp : Bool) : Nat :=
  max (F a) (max (if hp then T a+1 else 0) (if a>=3 then a+4 else 0))
def lower (s m : Nat) : Nat := max 1127 (max ((s+1)*(s+1)) (F (m-1)+1))
def upper (m : Nat) : Nat := 2*F m-2

def triExact (s h m : Nat) (ps : List Nat) (hp : Bool) : Bool :=
  let lo := lower s m
  let hi := upper m
  let q0 := qmin h (max 9 (ceildiv lo h))
  if q0*h>hi then true else
  let A := origin h s m q0 hp
  if A<1 || worstz h s m A ps*((h+1)/2)>=T s+1 then true else
  (List.range A).all fun i =>
    let a := i+1
    let B := invcredit h a
    if B=h+1 then true else
    let z := zbound h m (s-a) a ps
    let q := qmin h (max q0 (z+1))
    q>min (hi/h) ((F m-1)/F a) || z*max B (oc h a hp)>=T s+1

def endExact (s h m : Nat) (ps : List Nat) (hp : Bool) : Bool :=
  let lo := lower s m
  let hi := min (upper m) ((s+2)*(s+2)-1)
  let q0 := qmin h (max 9 (ceildiv lo h))
  let qh := qmax h (hi/h)
  if q0>qh then true else
  let A := origin h s m q0 hp
  if worstz h s m A ps>=qh then true else
  (List.range (A+1)).all fun a =>
    let z := zbound h m (s-a) a ps
    let qhi := qmax h (min qh ((F m-1)/F a))
    if qhi<q0 || z>=qhi then true else
    let k := s+1
    let M := k*k+k+1
    2*z>=qhi+2 && (k%2=0 || M%h != 0 || M<lo || M>hi || M/h<q0 || M/h>qhi || M/h<13 || z>=M/h)

-- Group all possible cardinalities in one conservative outer profile.
def checkSH (s h : Nat) (endpoint : Bool) (ps : List Nat) (hp : Bool) : Bool :=
  let m0 := if endpoint then 2*s+1 else 2*s-1
  let m1 := 2*s+3
  let lo := lower s m0
  let hi0 := upper m1
  let hi := if endpoint then min hi0 ((s+2)*(s+2)-1) else hi0
  if h>=6*(s+2) || h>hi/9 then true else
  let q0 := qmin h (max 9 (ceildiv lo h))
  let qh := qmax h (hi/h)
  if q0>qh then true else
  let A := origin h s m1 q0 hp
  if !endpoint && A<1 then true else
  let z := worstz h s m0 A ps
  if (if endpoint then z>=qh else z*((h+1)/2)>=T s+1) then true else
  (List.range (m1-m0+1)).all fun j =>
    if endpoint then endExact s h (m0+j) ps hp else triExact s h (m0+j) ps hp

-- Iterate h first, so prime divisors are shared across half-size profiles.
def checkH (h : Nat) : Bool :=
  let ps := primes h
  let hp := prime h
  (List.range 78).all (fun i => checkSH (22+i) h false ps hp) &&
  (List.range 68).all (fun i => checkSH (32+i) h true ps hp)
def checkRange (start n : Nat) : Bool := (List.range n).all (fun i => checkH (start+2*i))

-- Exact binomial probabilities are compared after clearing denominators.
def choose (n k : Nat) : Nat :=
  if k>n then 0 else (List.range k).foldl (fun a i => a*(n-i)/(i+1)) 1
-- The iterative recurrence C(n,i+1)=C(n,i)*(n-i)/(i+1) is exact.
def tailnum (n t : Nat) : Nat := (List.range (t+1)).foldl (fun a i => a+choose n i) 0
def nmark (m p : Nat) : Nat := m+1-Nat.sqrt ((m+1)*(m+1)/p)-(if m%2=1 then 1 else 2)
def rankcheck (m r3 r5 r7 : Nat) : Bool :=
  let P := r3*r5*r7
  let lo := max 1127 (F (m-1)+1)
  let hi := upper m
  let q := oddUp (ceildiv lo P)
  if P*q>hi || r3>m+3 then true else
  let n3 := nmark m 3
  let n5 := nmark m 5
  let n7 := nmark m 7
  -- Multiply probability by 6*2^(n3+n5+n7).
  6*(r3-1)*tailnum n3 5*2^(n5+n7)
  +3*(r5-1)*tailnum n5 7*2^(n3+n7)
  +2*(r7-1)*tailnum n7 9*2^(n3+n5) < 6*2^(n3+n5+n7)
def checkRankM (m : Nat) : Bool :=
  ([3,9,27] : List Nat).all fun r3 =>
  ([1,5,25,125,625] : List Nat).all fun r5 =>
  ([1,7,49,343,2401] : List Nat).all fun r7 => rankcheck m r3 r5 r7

def tailbase (m : Nat) : Bool :=
  let n3 := 2*(m+1)/5-1
  let n5 := 11*(m+1)/20-1
  let n7 := 3*(m+1)/5-1
  let c := (m+1)*(m+1)-6
  -- Coefficients m+2, c/12, c/18. Multiply by 36*2^sum.
  36*(m+2)*tailnum n3 5*2^(n5+n7)
  +3*c*tailnum n5 7*2^(n3+n7)
  +2*c*tailnum n7 9*2^(n3+n5) < 36*2^(n3+n5+n7)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ranks : (List.range 14).all (fun i => checkRankM (47+i)) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tailbases : ([61,62,63,64,65] : List Nat).all tailbase = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_5_43 : checkRange 5 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_45_83 : checkRange 45 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_85_123 : checkRange 85 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_125_163 : checkRange 125 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_165_203 : checkRange 165 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_205_243 : checkRange 205 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_245_283 : checkRange 245 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_285_323 : checkRange 285 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_325_363 : checkRange 325 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_365_403 : checkRange 365 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_405_443 : checkRange 405 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_445_483 : checkRange 445 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_485_523 : checkRange 485 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_525_563 : checkRange 525 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_565_603 : checkRange 565 20 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_605_605 : checkRange 605 1 = true := by decide +kernel

#print axioms check_5_43
#print axioms check_45_83
#print axioms check_85_123
#print axioms check_125_163
#print axioms check_165_203
#print axioms check_205_243
#print axioms check_245_283
#print axioms check_285_323
#print axioms check_325_363
#print axioms check_365_403
#print axioms check_405_443
#print axioms check_445_483
#print axioms check_485_523
#print axioms check_525_563
#print axioms check_565_603
#print axioms check_605_605
#print axioms ranks
#print axioms tailbases

end NearHalf50
