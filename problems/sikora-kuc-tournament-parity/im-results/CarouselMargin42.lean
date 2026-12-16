import Std

/-! Exact graph-witness certificate for Agent 42's all-order C5/C7 rigidity.
Every possible orientation of the extra vertex is enumerated by signWords.
The certificate checks direct kernel equations, positive integer weights,
actual regularity, and the cone predicate. No Pfaffian formula or LP solver
is used by the kernel checker. General all-order argument is in the manuscript. -/

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace CarouselMargin42

def signWords : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => (signWords n).flatMap (fun w => [(-1)::w, 1::w])

def paritySign (i : Nat) : Int := if i % 2 == 0 then 1 else -1

def fwd (m : Nat) (p q : List Int) (i j : Nat) : Int :=
  if j < m then paritySign (i+j) else
  if j == m then -(p[i]?.getD 0) else -(q[i]?.getD 0)

def arc (m : Nat) (p q : List Int) (i j : Nat) : Int :=
  if i == j then 0 else if i < j then fwd m p q i j else -(fwd m p q j i)

def pay (m : Nat) (p q : List Int) (i : Nat) (s : List Nat) (w : List Int) : Int :=
  (s.zip w).foldl (fun t (j,k) => t + arc m p q i j * k) 0

def positive (m : Nat) (p q : List Int) (s : List Nat) (w : List Int) : Bool :=
  s.length == w.length && w.all (fun k => k > 0) && s.all (fun i => pay m p q i s w == 0)

def regular (m : Nat) (p q : List Int) (s : List Nat) : Bool :=
  positive m p q s (List.replicate s.length 1)

def combos : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | a::as, k+1 => (combos as k).map (fun s => a::s) ++ combos as (k+1)

def cone (m : Nat) (p q : List Int) (s : List Nat) : Bool :=
  (combos s 3).any (fun r => regular m p q r &&
    s.any (fun x => !r.contains x && (pay m p q x r [1,1,1]).natAbs == 3))

def payoffSign (x : Int) : Int := if x > 0 then 1 else if x < 0 then -1 else 0

def signSum (m : Nat) (p q : List Int) (s : List Nat) (w : List Int) (n : Nat) : Int :=
  ((List.range n).filter (fun i => !s.contains i)).foldl
    (fun z i => z + payoffSign (pay m p q i s w)) 0

abbrev Receipt := Nat × Nat × Nat × Nat

def decodeSigns (n mask : Nat) : List Int := (List.range n).map (fun i => if mask.testBit i then 1 else -1)
def decodeSet (n mask : Nat) : List Nat := (List.range n).filter mask.testBit
def decodeWeights (n w : Nat) : List Int := (List.range n).map (fun i => Int.ofNat ((w / (16^i)) % 16))

structure Case where
  m : Nat
  p : List Int
  ps : List Nat
  pw : List Int
  qs : List Nat
  prior : List Nat
  rs : List Receipt

def receiptOK (c : Case) (r : Receipt) : Bool :=
  let (ym,sm,wc,pv) := r
  let y := decodeSigns (c.m+1) ym
  let s := decodeSet (c.m+2) sm
  let w := decodeWeights c.m wc
  s.length == c.m &&
  if pv == 0 then positive c.m c.p y s w && (!regular c.m c.p y s || cone c.m c.p y s)
  else let i := pv-1
       i < c.m+2 && !s.contains i && regular c.m c.p y s && !cone c.m c.p y s &&
       c.prior.contains (pay c.m c.p y i s (List.replicate c.m 1)).natAbs

def baseOK (c : Case) : Bool :=
  c.ps.all (fun i => i < c.m+1) && c.ps.eraseDups.length == c.ps.length &&
  c.qs.length == c.m-2 && c.qs.all (fun i => i < c.m) && c.qs.eraseDups.length == c.qs.length &&
  positive c.m c.p [] c.ps c.pw && regular c.m c.p [] c.qs && !cone c.m c.p [] c.qs &&
  signSum c.m c.p [] c.ps c.pw (c.m+1) == -(Int.ofNat (c.m+1-c.ps.length)) &&
  signSum c.m c.p [] c.qs (List.replicate c.qs.length 1) (c.m+1) == 1

def rowsOK (c : Case) : Bool := (signWords (c.m+1)).all (fun y =>
  if payoffSign (pay c.m c.p y (c.m+1) c.ps c.pw) >
     payoffSign (pay c.m c.p y (c.m+1) c.qs (List.replicate c.qs.length 1)) then
    c.rs.any (fun r => decodeSigns (c.m+1) r.1 == y && receiptOK c r)
  else true)

def checked (c : Case) : Bool := baseOK c && rowsOK c

def case0 : Case := { m := 5, p := [-1, 1, 1, 1, 1], ps := [0, 1, 5], pw := [1, 1, 1], qs := [0, 1, 2], prior := [], rs := [
  (34,103,69939,0), (50,103,69939,0), (42,103,69939,0), (58,103,69939,0),
  (33,110,209169,0), (49,93,78609,0), (41,109,201009,0), (57,109,201009,0)
] }
theorem checked0 : checked case0 = true := by decide
#print axioms checked0

def case1 : Case := { m := 7, p := [-1, -1, 1, 1, 1, 1, 1], ps := [0, 1, 2, 3, 7], pw := [1, 3, 3, 1, 1], qs := [0, 1, 2, 3, 6], prior := [], rs := [
  (140,415,17905523,0), (172,319,17896241,0), (156,351,17904979,0), (188,351,17904979,0),
  (138,415,17904979,0), (170,415,17904979,0), (154,351,17904435,0), (186,351,17904435,0),
  (6,415,18036085,0), (134,415,18175895,0), (38,415,18036085,0), (166,415,18175895,0),
  (22,351,17895731,0), (150,351,17895731,0), (54,351,17895731,0), (182,351,17895731,0),
  (133,415,17896241,0), (165,415,17896241,0), (149,463,17896241,0), (181,463,17896241,0),
  (131,415,17895697,0), (163,415,17895697,0), (147,463,17895697,0), (179,463,17895697,0)
] }
theorem checked1 : checked case1 = true := by decide
#print axioms checked1

def case2 : Case := { m := 7, p := [-1, 1, -1, 1, 1, 1, 1], ps := [0, 1, 2, 3, 7], pw := [1, 1, 1, 1, 1], qs := [0, 1, 2, 3, 4], prior := [], rs := [
  (140,415,17904979,0), (204,415,17904979,0), (172,319,17896241,0), (236,319,17896241,0),
  (138,415,17904435,0), (202,415,17904435,0), (170,415,17904435,0), (234,415,17904435,0),
  (134,415,17895731,0), (198,415,17895731,0), (166,415,17895731,0), (230,415,17895731,0),
  (137,415,17904401,0), (201,415,17904401,0), (169,415,17904401,0), (233,415,17904401,0),
  (133,499,53547281,0), (197,375,20123921,0), (165,439,51458321,0), (229,439,51458321,0),
  (131,505,53547281,0), (195,379,22360339,0), (163,379,20132115,0), (227,381,20271889,0)
] }
theorem checked2 : checked case2 = true := by decide
#print axioms checked2

def case3 : Case := { m := 7, p := [-1, 1, 1, -1, 1, 1, 1], ps := [0, 1, 3, 4, 7], pw := [1, 1, 1, 1, 1], qs := [0, 3, 4, 5, 6], prior := [], rs := [
  (152,475,22090579,0), (156,351,17904979,0), (146,415,18034995,0), (210,415,18034995,0),
  (178,319,18034961,0), (138,415,17895731,0), (202,415,17895731,0), (170,415,17895731,0),
  (26,351,17904435,0), (154,351,17904435,0), (150,351,17895731,0), (214,443,17904401,0),
  (182,351,17895731,0), (142,367,19993429,0), (206,375,20123955,0), (174,375,17895731,0),
  (30,367,19993429,0), (158,367,19993429,0), (145,415,18034961,0), (137,487,53547281,0),
  (149,505,17896241,0), (141,367,19993395,0), (131,415,18166069,0), (195,415,18166069,0),
  (163,415,18166069,0), (19,379,19992851,0), (147,463,18166069,0), (11,367,19992851,0),
  (139,367,19992851,0), (135,375,22221109,0), (199,379,22360339,0), (167,379,20132115,0),
  (23,379,19992851,0), (151,379,19992851,0), (15,375,22221109,0), (143,375,22221109,0)
] }
theorem checked3 : checked case3 = true := by decide
#print axioms checked3

def case4 : Case := { m := 7, p := [-1, 1, 1, 1, 1, 1, 1], ps := [0, 1, 7], pw := [1, 1, 1], qs := [0, 1, 4, 5, 6], prior := [3], rs := [
  (130,415,53547383,0), (194,127,0,9), (162,127,0,9), (146,127,0,9),
  (138,127,0,9), (202,367,0,8), (170,319,0,8), (154,351,17904435,0),
  (134,127,0,9), (198,375,20123955,0), (166,375,17895731,0), (150,351,17895731,0),
  (142,367,19993429,0), (206,375,20123955,0), (174,375,17895731,0), (158,367,19993429,0),
  (129,415,53547281,0), (193,127,0,9), (161,127,0,9), (145,127,0,9),
  (137,127,0,9), (201,381,20123921,0), (169,381,0,8), (153,351,17904401,0),
  (133,127,0,9), (197,375,20123921,0), (165,375,0,8), (149,351,0,8),
  (141,367,19993395,0), (205,375,20123921,0), (173,375,0,8), (157,367,19993395,0),
  (3,127,0,9), (131,127,0,9), (11,367,19992851,0), (139,367,19992851,0),
  (7,375,22221109,0), (135,375,22221109,0), (15,375,22221109,0), (143,375,22221109,0)
] }
theorem checked4 : checked case4 = true := by decide
#print axioms checked4

def rot (s : List Int) (i : Nat) : List Int := s.drop i ++ s.take i

def covers (m : Nat) (reps : List (List Int)) : Bool :=
  (signWords m).all (fun s =>
    if 3 <= s.sum && s.sum < Int.ofNat m then
      (List.range m).any (fun i => reps.contains (rot s i))
    else true)

theorem covered5 : covers 5 [case0.p] = true := by decide
#print axioms covered5

theorem covered7 : covers 7 [case1.p, case2.p, case3.p, case4.p] = true := by decide
#print axioms covered7

end CarouselMargin42

