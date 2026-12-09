
import Std
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace DualPolarReal97

abbrev Term := Nat × Nat × Int
abbrev Poly := List Term

def addTerm (t : Term) : Poly → Poly
  | [] => if t.2.2 = 0 then [] else [t]
  | h :: rest =>
    if h.1 = t.1 && h.2.1 = t.2.1 then
      let c := h.2.2 + t.2.2
      if c = 0 then rest else (h.1, h.2.1, c) :: rest
    else h :: addTerm t rest

def add (p q : Poly) : Poly := q.foldl (fun acc t => addTerm t acc) p
def neg (p : Poly) : Poly := p.map (fun t => (t.1, t.2.1, -t.2.2))
def scale (c : Int) (p : Poly) : Poly := p.map (fun t => (t.1, t.2.1, c*t.2.2))
def mul (p q : Poly) : Poly :=
  p.foldl (fun acc t =>
    q.foldl (fun acc' u => addTerm (t.1+u.1,t.2.1+u.2.1,t.2.2*u.2.2) acc') acc) []
def power (p : Poly) : Nat → Poly
  | 0 => [(0,0,1)]
  | n+1 => mul p (power p n)

def const (c : Int) : Poly := [(0,0,c)]
def av : Poly := [(1,0,1)]
def zv : Poly := [(0,1,1)]
local infixl:65 " +ₚ " => add
local infixl:65 " -ₚ " => fun p q => add p (neg q)
local infixl:70 " *ₚ " => mul
local infixr:80 " ^ₚ " => power
local infixr:75 " •ₚ " => scale

def coeff (p : Poly) (i j : Nat) : Int :=
  p.foldl (fun acc t => if t.1 = i && t.2.1 = j then acc+t.2.2 else acc) 0

def sameBox (p q : Poly) (da dz : Nat) : Bool :=
  (p ++ q).all (fun t => t.1 ≤ da && t.2.1 ≤ dz) &&
  (List.range (da+1)).all (fun i =>
    (List.range (dz+1)).all (fun j => coeff p i j == coeff q i j))

def sFactored : Poly :=
  let w := av ^ₚ 2
  let u := w +ₚ 4 •ₚ av +ₚ const 8
  let e := av +ₚ const 1
  let v1 := 25 •ₚ u -ₚ 28 •ₚ w
  let v2 := 25 •ₚ u -ₚ 22 •ₚ w
  let v3 := 25 •ₚ (u ^ₚ 2) +ₚ 22 •ₚ (u *ₚ w) -ₚ 50 •ₚ (w ^ₚ 2)
  let v4 := 25 •ₚ (u ^ₚ 3) +ₚ 22 •ₚ ((u ^ₚ 2) *ₚ w) -ₚ 50 •ₚ (w ^ₚ 3)
  let p1 := v1 *ₚ v2 *ₚ (u ^ₚ 4) -ₚ
    2500 •ₚ ((u ^ₚ 3 -ₚ zv *ₚ (w ^ₚ 3)) *ₚ (e *ₚ (u ^ₚ 2) +ₚ zv *ₚ (w ^ₚ 2)))
  let p2 := v3 *ₚ v4 *ₚ u +ₚ 2500 •ₚ ((u -ₚ zv *ₚ w) *ₚ (e +ₚ zv) *ₚ (w ^ₚ 4))
  p1 *ₚ p2 +ₚ 2500 •ₚ ((w ^ₚ 2) *ₚ (u ^ₚ 2) *ₚ v2 *ₚ
    (u ^ₚ 2 -ₚ zv *ₚ (w ^ₚ 2)) *ₚ (e *ₚ u +ₚ zv *ₚ w) *ₚ v4)

def sExpanded : Poly := [
  (24, 0, (-81 : Int)),
  (23, 1, (67500 : Int)),
  (23, 0, (-48492 : Int)),
  (22, 2, (-6182500 : Int)),
  (22, 1, (4850000 : Int)),
  (22, 0, (139028 : Int)),
  (21, 3, (-12500000 : Int)),
  (21, 2, (-45420000 : Int)),
  (21, 1, (271090000 : Int)),
  (21, 0, (-182242256 : Int)),
  (20, 4, (-6250000 : Int)),
  (20, 3, (-50000000 : Int)),
  (20, 2, (126140000 : Int)),
  (20, 1, (4925660000 : Int)),
  (20, 0, (-5938427696 : Int)),
  (19, 3, (-150000000 : Int)),
  (19, 2, (3077200000 : Int)),
  (19, 1, (49983120000 : Int)),
  (19, 0, (-92889279872 : Int)),
  (18, 3, (-100000000 : Int)),
  (18, 2, (18718880000 : Int)),
  (18, 1, (336563200000 : Int)),
  (18, 0, (-935306644480 : Int)),
  (17, 3, (800000000 : Int)),
  (17, 2, (65289600000 : Int)),
  (17, 1, (1614141440000 : Int)),
  (17, 0, (-6775493741568 : Int)),
  (16, 3, (3200000000 : Int)),
  (16, 2, (145720960000 : Int)),
  (16, 1, (5608055040000 : Int)),
  (16, 0, (-37251794422784 : Int)),
  (15, 3, (4800000000 : Int)),
  (15, 2, (200488960000 : Int)),
  (15, 1, (13428492800000 : Int)),
  (15, 0, (-159287176658944 : Int)),
  (14, 3, (3200000000 : Int)),
  (14, 2, (99604480000 : Int)),
  (14, 1, (16175027200000 : Int)),
  (14, 0, (-530329971998720 : Int)),
  (13, 2, (-209920000000 : Int)),
  (13, 1, (-28400844800000 : Int)),
  (13, 0, (-1329056150257664 : Int)),
  (12, 2, (-524288000000 : Int)),
  (12, 1, (-222825308160000 : Int)),
  (12, 0, (-2174690851618816 : Int)),
  (11, 2, (-512000000000 : Int)),
  (11, 1, (-712917811200000 : Int)),
  (11, 0, (-402058295902208 : Int)),
  (10, 2, (-204800000000 : Int)),
  (10, 1, (-1566558453760000 : Int)),
  (10, 0, (11833727157010432 : Int)),
  (9, 1, (-2584184094720000 : Int)),
  (9, 0, (49261584807100416 : Int)),
  (8, 1, (-3257645137920000 : Int)),
  (8, 0, (128588974552776704 : Int)),
  (7, 1, (-3094347776000000 : Int)),
  (7, 0, (253053325908377600 : Int)),
  (6, 1, (-2117074944000000 : Int)),
  (6, 0, (393761440713932800 : Int)),
  (5, 1, (-943718400000000 : Int)),
  (5, 0, (489504804700160000 : Int)),
  (4, 1, (-209715200000000 : Int)),
  (4, 0, (481763126149120000 : Int)),
  (3, 0, (365407764480000000 : Int)),
  (2, 0, (202601660416000000 : Int)),
  (1, 0, (73819750400000000 : Int)),
  (0, 0, (13421772800000000 : Int))
]

def dExpanded : Poly := [
  (6, 7, (1 : Int)),
  (6, 6, (-1 : Int)),
  (6, 5, (-2 : Int)),
  (6, 4, (2 : Int)),
  (6, 3, (1 : Int)),
  (6, 2, (-1 : Int)),
  (5, 7, (2 : Int)),
  (5, 6, (-8 : Int)),
  (5, 5, (-8 : Int)),
  (5, 4, (18 : Int)),
  (5, 3, (8 : Int)),
  (5, 2, (-10 : Int)),
  (5, 1, (-2 : Int)),
  (4, 7, (3 : Int)),
  (4, 6, (-17 : Int)),
  (4, 5, (-9 : Int)),
  (4, 4, (57 : Int)),
  (4, 3, (22 : Int)),
  (4, 2, (-36 : Int)),
  (4, 1, (-15 : Int)),
  (4, 0, (-5 : Int)),
  (3, 7, (2 : Int)),
  (3, 6, (-16 : Int)),
  (3, 4, (74 : Int)),
  (3, 3, (8 : Int)),
  (3, 2, (-90 : Int)),
  (3, 1, (-58 : Int)),
  (3, 0, (-28 : Int)),
  (2, 7, (1 : Int)),
  (2, 6, (-17 : Int)),
  (2, 5, (-38 : Int)),
  (2, 4, (-46 : Int)),
  (2, 3, (-127 : Int)),
  (2, 2, (-205 : Int)),
  (2, 1, (-144 : Int)),
  (2, 0, (-72 : Int)),
  (1, 6, (-12 : Int)),
  (1, 5, (-60 : Int)),
  (1, 4, (-180 : Int)),
  (1, 3, (-312 : Int)),
  (1, 2, (-372 : Int)),
  (1, 1, (-252 : Int)),
  (1, 0, (-108 : Int)),
  (0, 6, (-4 : Int)),
  (0, 5, (-24 : Int)),
  (0, 4, (-84 : Int)),
  (0, 3, (-176 : Int)),
  (0, 2, (-252 : Int)),
  (0, 1, (-216 : Int)),
  (0, 0, (-108 : Int))
]

/-- n choose k, with the out-of-range value zero. -/
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def binom (n k : Nat) : Nat :=
  if k ≤ n then fact n / (fact k * fact (n-k)) else 0
def ico (n k : Nat) : Int := Int.ofNat (binom n k)

-- Coefficient of x^k in (24300+24881*x)^i (1+x)^(24-i).
def boxA (i k : Nat) : Int :=
  (List.range (min i k + 1)).foldl (fun s r =>
    s + ico i r * (24300:Int)^(i-r) * (24881:Int)^r * ico (24-i) (k-r)) 0

-- Coefficient of y^l in y^j (1+y)^(4-j).
def boxZ (j l : Nat) : Int :=
  if j ≤ l then ico (4-j) (l-j) else 0

def homCoeff (k l : Nat) : Int :=
  sExpanded.foldl (fun s t =>
    s + t.2.2 * (10000:Int)^(24-t.1) * boxA t.1 k * boxZ t.2.1 l) 0

def posRow (k : Nat) : Bool :=
  (List.range 5).all (fun l => 0 < homCoeff k l)

-- For the discriminant of the monic cubic lambda^3+B lambda^2+C lambda+D.
def discrFactored : Poly :=
  let a := av
  let q := zv
  let a1 := a
  let a2 := a *ₚ q
  let a3 := a *ₚ (q ^ₚ 2)
  let b2 := (q -ₚ const 1) *ₚ (a +ₚ const 2)
  let b3 := (q ^ₚ 2 -ₚ const 1) *ₚ (const 1 +ₚ (a +ₚ const 1) *ₚ q)
  let b := neg (a1 +ₚ a2 +ₚ a3)
  let c := a1 *ₚ a2 +ₚ a1 *ₚ a3 +ₚ a2 *ₚ a3 +ₚ b2 +ₚ b3
  let d := neg (a1 *ₚ a2 *ₚ a3 +ₚ a3 *ₚ b2 +ₚ a1 *ₚ b3)
  (b ^ₚ 2) *ₚ (c ^ₚ 2) -ₚ 4 •ₚ (c ^ₚ 3) -ₚ
    4 •ₚ ((b ^ₚ 3) *ₚ d) -ₚ 27 •ₚ (d ^ₚ 2) +ₚ 18 •ₚ (b *ₚ c *ₚ d)

def dFull : Poly := (zv -ₚ const 1) ^ₚ 3 *ₚ dExpanded

-- Cleared numerator coefficients of D(12/5+x,39/10+y).
def dShiftCoeff (k l : Nat) : Int :=
  dExpanded.foldl (fun s t =>
    if k ≤ t.1 && l ≤ t.2.1 then
      s + t.2.2 * ico t.1 k * ico t.2.1 l *
      (12:Int)^(t.1-k) * (39:Int)^(t.2.1-l) *
      (5:Int)^(6-t.1+k) * (10:Int)^(7-t.2.1+l)
    else s) 0

def dPosRow (k : Nat) : Bool :=
  (List.range 8).all (fun l => 0 < dShiftCoeff k l)

def H (a : Int) (den : Int) : Int :=
  13*a^8+96*a^7*den+192*a^6*den^2+32*a^5*den^3-
  1216*a^4*den^4-2816*a^3*den^5-3840*a^2*den^6-
  2048*a*den^7-1024*den^8

def hPoly : Poly :=
  13 •ₚ (av ^ₚ 8) +ₚ 96 •ₚ (av ^ₚ 7) +ₚ 192 •ₚ (av ^ₚ 6) +ₚ
  32 •ₚ (av ^ₚ 5) -ₚ 1216 •ₚ (av ^ₚ 4) -ₚ 2816 •ₚ (av ^ₚ 3) -ₚ
  3840 •ₚ (av ^ₚ 2) -ₚ 2048 •ₚ av -ₚ const 1024

def boundaryHom : Poly :=
  let w := av ^ₚ 2
  let u := w +ₚ 4 •ₚ av +ₚ const 8
  dFull.foldl (fun acc t => acc +ₚ t.2.2 •ₚ
    ((av ^ₚ t.1) *ₚ (u ^ₚ t.2.1) *ₚ (w ^ₚ (10-t.2.1)))) []

def boundaryFactored : Poly :=
  (-512) •ₚ ((av ^ₚ 2) *ₚ ((av +ₚ const 2) ^ₚ 8) *ₚ
    (av ^ₚ 2 +ₚ 2 •ₚ av +ₚ const 4) *ₚ hPoly)

def qNumer (a den : Int) : Int := a^2+4*a*den+8*den^2

theorem pivot_coeff_identity : sameBox sFactored sExpanded 24 4 = true := by decide
theorem pivot_all_positive : (List.range 25).all posRow = true := by decide
theorem discriminant_coeff_identity : sameBox discrFactored dFull 6 10 = true := by decide
theorem discriminant_positive : (List.range 6).all (fun i => dPosRow (i+1)) = true := by decide
theorem discriminant_q_positive : (List.range 7).all (fun j => 0 < dShiftCoeff 0 (j+1)) = true := by decide
theorem boundary_discriminant : sameBox boundaryHom boundaryFactored 26 0 = true := by decide
theorem boundary_bracket :
  H 24631837 10000000 < 0 ∧ H 24631838 10000000 > 0 := by decide
theorem q_box :
  qNumer 243 100 > 4*243^2 ∧
  10*qNumer 24881 10000 < 39*24881^2 := by decide
theorem transition_bracket :
  10000000*qNumer 24631838 10000000 > 39424637*24631838^2 ∧
  10000000*qNumer 24631837 10000000 < 39424640*24631837^2 := by decide

#print axioms pivot_coeff_identity
#print axioms pivot_all_positive
#print axioms discriminant_coeff_identity
#print axioms discriminant_positive
#print axioms discriminant_q_positive
#print axioms boundary_discriminant
#print axioms boundary_bracket
#print axioms q_box
#print axioms transition_bracket
end DualPolarReal97
