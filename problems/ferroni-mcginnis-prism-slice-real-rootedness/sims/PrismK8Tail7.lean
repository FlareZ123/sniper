import Std

/-! Independent exact k=8 tail certificate (Agent 7).
    Uses the mathematical polynomial/endpoint bounds in the accompanying review.
    Integer comparisons prove every Bernstein cell and term ceiling; no floating
    point or native_decide. The trigonometric and calculus implications are analytic. -/
namespace PrismK8Tail7
set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024

def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n j : Nat) : Nat := if j <= n then fact n / (fact j * fact (n-j)) else 0

def coeff (p : List (Nat × Int)) (j : Nat) : Int :=
  (p.map (fun x => if x.1 = j then x.2 else 0)).sum

def pmul (p q : List (Nat × Int)) : List (Nat × Int) :=
  p.flatMap (fun x => q.map (fun y => (x.1+y.1, x.2*y.2)))

-- Common positive denominator: 10000 * 1000^2.
def ratioPoly (a h : Nat) (c : Int) : List (Nat × Int) :=
  pmul [(0,10000),(8,-2*c),(16,10000)]
    [(0,1000000),(a,-2000 * Int.ofNat h),(2*a,Int.ofNat (h*h))] ++
  [(0,-10000000000),(a,18476000000),(2*a,-10000000000)]

def basePoly : List (Nat × Int) :=
  pmul [(0,10000),(1,-7666),(2,10000)]
    [(0,1000000),(1,-1080000),(2,291600)] ++
  [(0,-10000000000),(1,18476000000),(2,-10000000000)]

-- Bernstein coefficient times D! * qd^D. All powers are integral.
def bernNum (p : List (Nat × Int)) (D qn qd i : Nat) : Int :=
  ((List.range (i+1)).map (fun j => coeff p j * Int.ofNat
    (qn^j * qd^(D-j) * choose i j * fact j * fact (D-j)))).sum

def bernOK (p : List (Nat × Int)) (D qn qd : Nat) : Bool :=
  (List.range (D+1)).all (fun i => decide (0 <= bernNum p D qn qd i))

def cosUpper : List Int := [-10000,0,5000,7074,8093,8662,9011]

def ratioOK (uN uD : Nat) (hs qs : List Nat) : Bool :=
  decide (hs.length = 7 ∧ qs.length = 7) && (List.range 7).all (fun i =>
    let a := i+1
    let h := hs[i]!
    let q := qs[i]!
    decide (0 < h ∧ h < 1000 ∧ q^a * uD >= 1000000^a * uN) &&
    bernOK (ratioPoly a h cosUpper[i]!) (16+2*a) q 1000000)

-- z* = max(400*L,8,64*p/(lambda*(64-p))), p=8*j/a.
def zstar (a j h ln ld : Nat) : Nat × Nat :=
  let bn := max (400*ln) (8*ld)
  let zn := 64*8*j*1000
  let zd := h*(64*a-8*j)
  if zn*ld >= bn*zd then (zn,zd) else (bn,ld)

-- C / 10^6 bounds the positive maximum of the term by clearing denominators
-- after raising to the a-th power. 64>p for every actual (a,j).
def termOK (a j h ln ld C : Nat) : Bool :=
  let (zn,zd) := zstar a j h ln ld
  let wD := 64000*zd
  let wN := wD+h*zn
  decide (0 < a ∧ 0 < j ∧ a+j <= 8 ∧ 8*j < 64*a ∧
    0 < h ∧ h < 1000 ∧ 0 < ld ∧ 0 < zd ∧
    C^a * zd^(8*j) * 400^((8-a)*j) * (fact j)^a * wN^(64*a) >=
      1000000^a * zn^(8*j) * wD^(64*a))

def termRowOK (hs : List Nat) (ln ld : Nat) (ts : List (List Nat)) : Bool :=
  decide (hs.length=7 ∧ ts.length=7) && (List.range 7).all (fun i =>
    let j := i+1
    let cs := ts[i]!
    decide (cs.length=8-j) && (List.range (8-j)).all (fun z =>
      termOK (z+1) j hs[z]! ln ld cs[z]!))

def termSum (ts : List (List Nat)) : Nat :=
  (ts.map (fun cs => cs.foldl max 0)).sum

def baseCeil : Nat := 11469

theorem base_bernstein : bernOK basePoly 4 1 1 = true := by decide

theorem base_ceiling : 4*baseCeil*68320^64 >= 3*1000000*64000^64 := by decide

-- Taylor endpoints and the conservative z >= 8 bound.
def coslo (x : Rat) : Rat := 1-x^2/2+x^4/24-x^6/720
def coshi (x : Rat) : Rat := coslo x + x^8/40320
def sinhi (x : Rat) : Rat := x-x^3/6+x^5/120

theorem trig_bounds : (9238:Rat)/10000 <= coslo (22/56) ∧
    coshi (3*157/400) <= (3833:Rat)/10000 ∧
    sinhi (22/56) <= (3829:Rat)/10000 ∧
    coshi (157/200) <= (7074:Rat)/10000 ∧
    coshi (157/250) <= (8093:Rat)/10000 ∧
    coshi (157/300) <= (8662:Rat)/10000 ∧
    coshi (157/350) <= (9011:Rat)/10000 := by grind [coslo, coshi, sinhi]

theorem z_lower : (8:Rat) <= ((157/50)-(22/7)^3/(6*400^2))/(3829/10000+22/(7*400)) := by grind

def hs0 : List Nat := [922, 922, 922, 914, 865, 723, 444]
def qs0 : List Nat := [12500, 111804, 232080, 334371, 416277, 481747, 534725]
def ts0 : List (List Nat) := [[1, 1, 11, 158, 1072, 8549, 144230], [1, 1, 1, 13, 410, 9283], [1, 1, 1, 1, 105], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_0 : ratioOK 1 80 hs0 qs0 = true := by decide

theorem terms_0 : termRowOK hs0 0 1 ts0 = true := by decide

theorem total_0 : baseCeil + termSum ts0 < 250000 := by decide

def hs1 : List Nat := [921, 921, 920, 904, 835, 673, 396]
def qs1 : List Nat := [25000, 158114, 292402, 397636, 478177, 540742, 590384]
def ts1 : List (List Nat) := [[1, 1, 12, 170, 1332, 12351, 207733], [1, 1, 1, 14, 510, 13410], [1, 1, 1, 1, 130], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_1 : ratioOK 1 40 hs1 qs1 = true := by decide

theorem terms_1 : termRowOK hs1 1 80 ts1 = true := by decide

theorem total_1 : baseCeil + termSum ts1 < 250000 := by decide

def hs2 : List Nat := [919, 919, 916, 886, 791, 611, 344]
def qs2 : List Nat := [50000, 223607, 368404, 472871, 549281, 606963, 651837]
def ts2 : List (List Nat) := [[1, 1, 5, 63, 631, 8543, 206981], [1, 1, 1, 8, 345, 12490], [1, 1, 1, 1, 126], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_2 : ratioOK 1 20 hs2 qs2 = true := by decide

theorem terms_2 : termRowOK hs2 1 40 ts2 = true := by decide

theorem total_2 : baseCeil + termSum ts2 < 250000 := by decide

def hs3 : List Nat := [915, 915, 905, 851, 728, 537, 291]
def qs3 : List Nat := [100000, 316228, 464159, 562342, 630958, 681293, 719686]
def ts3 : List (List Nat) := [[1, 1, 1, 1, 7, 360, 49657], [1, 1, 1, 1, 12, 1324], [1, 1, 1, 1, 13], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_3 : ratioOK 1 10 hs3 qs3 = true := by decide

theorem terms_3 : termRowOK hs3 1 20 ts3 = true := by decide

theorem total_3 : baseCeil + termSum ts3 < 250000 := by decide

def hs4 : List Nat := [911, 911, 892, 818, 680, 489, 259]
def qs4 : List Nat := [150000, 387299, 531330, 622333, 684256, 728924, 762604]
def ts4 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1946], [1, 1, 1, 1, 1, 7], [1, 1, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_4 : ratioOK 3 20 hs4 qs4 = true := by decide

theorem terms_4 : termRowOK hs4 1 10 ts4 = true := by decide

theorem total_4 : baseCeil + termSum ts4 < 250000 := by decide

def hs5 : List Nat := [905, 905, 877, 788, 641, 453, 236]
def qs5 : List Nat := [200000, 447214, 584804, 668741, 724780, 764725, 794598]
def ts5 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 128], [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_5 : ratioOK 1 5 hs5 qs5 = true := by decide

theorem terms_5 : termRowOK hs5 3 20 ts5 = true := by decide

theorem total_5 : baseCeil + termSum ts5 < 250000 := by decide

def hs6 : List Nat := [893, 893, 844, 733, 580, 401, 205]
def qs6 : List Nat := [300000, 547723, 669433, 740083, 786004, 818189, 841983]
def ts6 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 29], [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_6 : ratioOK 3 10 hs6 qs6 = true := by decide

theorem terms_6 : termRowOK hs6 1 5 ts6 = true := by decide

theorem total_6 : baseCeil + termSum ts6 < 250000 := by decide

def hs7 : List Nat := [879, 878, 809, 685, 532, 363, 184]
def qs7 : List Nat := [400000, 632456, 736807, 795271, 832554, 858375, 877307]
def ts7 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_7 : ratioOK 2 5 hs7 qs7 = true := by decide

theorem terms_7 : termRowOK hs7 3 10 ts7 = true := by decide

theorem total_7 : baseCeil + termSum ts7 < 250000 := by decide

def hs8 : List Nat := [862, 859, 773, 643, 493, 333, 168]
def qs8 : List Nat := [500000, 707107, 793701, 840897, 870551, 890899, 905724]
def ts8 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_8 : ratioOK 1 2 hs8 qs8 = true := by decide

theorem terms_8 : termRowOK hs8 2 5 ts8 = true := by decide

theorem total_8 : baseCeil + termSum ts8 < 250000 := by decide

def hs9 : List Nat := [823, 798, 686, 556, 419, 281, 140]
def qs9 : List Nat := [750000, 866026, 908561, 930605, 944088, 953185, 959736]
def ts9 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_9 : ratioOK 3 4 hs9 qs9 = true := by decide

theorem terms_9 : termRowOK hs9 1 2 ts9 = true := by decide

theorem total_9 : baseCeil + termSum ts9 < 250000 := by decide

def hs10 : List Nat := [804, 723, 609, 489, 367, 245, 122]
def qs10 : List Nat := [1000000, 1000000, 1000000, 1000000, 1000000, 1000000, 1000000]
def ts10 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1], [1, 1], [1]]

theorem ratio_10 : ratioOK 1 1 hs10 qs10 = true := by decide

theorem terms_10 : termRowOK hs10 3 4 ts10 = true := by decide

theorem total_10 : baseCeil + termSum ts10 < 250000 := by decide

#print axioms base_bernstein
#print axioms base_ceiling
#print axioms trig_bounds
#print axioms z_lower
#print axioms ratio_0
#print axioms terms_0
#print axioms total_0
#print axioms ratio_1
#print axioms terms_1
#print axioms total_1
#print axioms ratio_2
#print axioms terms_2
#print axioms total_2
#print axioms ratio_3
#print axioms terms_3
#print axioms total_3
#print axioms ratio_4
#print axioms terms_4
#print axioms total_4
#print axioms ratio_5
#print axioms terms_5
#print axioms total_5
#print axioms ratio_6
#print axioms terms_6
#print axioms total_6
#print axioms ratio_7
#print axioms terms_7
#print axioms total_7
#print axioms ratio_8
#print axioms terms_8
#print axioms total_8
#print axioms ratio_9
#print axioms terms_9
#print axioms total_9
#print axioms ratio_10
#print axioms terms_10
#print axioms total_10
end PrismK8Tail7
