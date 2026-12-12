import Std

namespace SixSpokeHigh

-- Unreduced exact fractions with positive denominator for all evaluated expressions.
-- Use explicit integer cross-products, not native-code evaluation.
structure Q where
  n : Int
  d : Int
  deriving Repr
instance (n : Nat) : OfNat Q n := ⟨⟨n,1⟩⟩
def ofN (n : Nat) : Q := ⟨n,1⟩
instance : Add Q := ⟨fun a b => ⟨a.n*b.d+b.n*a.d,a.d*b.d⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.n*b.d-b.n*a.d,a.d*b.d⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.n*b.n,a.d*b.d⟩⟩
instance : Div Q := ⟨fun a b =>
  if b.n < 0 then ⟨-a.n*b.d,-a.d*b.n⟩ else ⟨a.n*b.d,a.d*b.n⟩⟩
def qlt (a b : Q) : Bool := decide (a.n*b.d < b.n*a.d)
def qle (a b : Q) : Bool := decide (a.n*b.d ≤ b.n*a.d)
def qeq (a b : Q) : Bool := decide (a.n*b.d = b.n*a.d)
def qmax (a b : Q) : Q := if qlt a b then b else a
def sq (a : Q) : Q := a*a
-- all finite ranges inclusive
def range (a b : Nat) : List Nat := (List.range (b+1-a)).map (a+·)
def h (r s : Nat) : Q := 1 / (1 - 1/ofN r - 1/ofN s)
def f (r s : Nat) : Q := h r s - sq (h r s) / (h s 3 * ofN s)
def ccap (_d r a : Nat) : Q :=
  let u := h 3 r
  let maxF := f r 3
  u - sq u / (ofN a*u + ofN (r-a)*maxF)
def R (d : Nat) : Q := 2/3 - 1/ofN d
def bound (d : Nat) : Q := 5 / (6*(1-R d)-1)
def g0 (d r : Nat) : Q :=
  let t := 1 / h 3 r
  R d*(1-R d) + t*(1-R d-t)
def mu (d r e s l : Nat) : Q :=
  1 + 2*ofN e + R d*(ofN e*h 3 r - ofN l*h 3 s)
def whole (x : Q) : Bool := decide (x.d > 0) && x.n % x.d == 0
def satOK (d r a e s l : Nat) : Bool :=
  if a == r then
    let m := mu d r e s l
    qle 3 m && whole (ofN d*m) && whole (6*m)
  else true
structure Ty where
  r : Nat
  a : Nat
  e : Nat
  deriving DecidableEq, Repr

def types (d : Nat) : List Ty := (range 3 (min 6 (d-1))).flatMap fun r =>
  (range 1 (min 6 r)).flatMap fun a =>
  (range 1 (if r == 3 then 2 else 1)).map fun e => ⟨r,a,e⟩

def ok (d : Nat) (x y : Ty) : Bool :=
  qlt (bound d) (ccap d x.r x.a + ccap d y.r y.a) &&
  qle (R d/6 + 1/(ofN x.r*h x.r 3)) (g0 d x.r) &&
  qle (R d/6 + 1/(ofN y.r*h y.r 3)) (g0 d y.r) &&
  satOK d x.r x.a x.e y.r y.e && satOK d y.r y.a y.e x.r x.e &&
  (if x.a == x.r && y.a == y.r then qeq (mu d x.r x.e y.r y.e) (mu d y.r y.e x.r x.e) else true)

def conclusion (d : Nat) (x y : Ty) : Bool :=
  x.r == 3 && y.r == 3 &&
  (if d <= 17 && x.a == 2 && y.a == 2 then true else
  (x.a == 3 || y.a == 3) &&
  (x.e == y.e || (d == 18 && ((x.a == 2 && x.e == 1 && y.a == 3 && y.e == 2) ||
                                  (y.a == 2 && y.e == 1 && x.a == 3 && x.e == 2)))))

-- Split by cut degree: each assertion checks all ordered type pairs.
def gate (d : Nat) : Bool := (types d).all fun x => (types d).all fun y => !ok d x y || conclusion d x y
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate16 : gate 16 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate17 : gate 17 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate18 : gate 18 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate19 : gate 19 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate20 : gate 20 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate21 : gate 21 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate22 : gate 22 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gate23 : gate 23 = true := by decide

def kmin (d : Nat) (m : Q) : Q :=
  let p := 1-R d-1/m
  5*(1/R d)*(1-p)/(6*p-1)

theorem sameLabelCap : (range 18 23).all (fun d => qlt 4 (kmin d (3*ofN d)) && qlt 4 (kmin d (5*ofN d))) = true := by decide

theorem satOneCap : (range 16 17).all (fun d => qlt 4 (kmin d (3*ofN d))) = true := by decide
theorem satTwoUnsatCap : (range 16 17).all (fun d => qlt (31/8) (kmin d (5*ofN d))) = true := by decide
def satRankBound (d : Nat) : Q :=
  let c := 1/R d
  1/6 + (2/6)*c/(c+6) + (3/6)*c/(c+4)
theorem satRank : (range 16 17).all (fun d => qlt (1/3+4/(5*ofN d)) (satRankBound d)) = true := by decide
theorem mixedLabelCap : qlt (31/8) (kmin 18 123) = true := by decide

theorem maxAtThree : (range 3 6).all (fun r => (range 3 22).all (fun s => qle (f r s) (f r 3))) = true := by decide
theorem cubicCap : (range 3 22).all (fun s => qle (f 3 s) 2) = true := by decide

#print axioms gate16
#print axioms gate17
#print axioms maxAtThree
#print axioms gate18
#print axioms gate19
#print axioms gate20
#print axioms gate21
#print axioms gate22
#print axioms gate23
#print axioms sameLabelCap
#print axioms satOneCap
#print axioms satTwoUnsatCap
#print axioms satRank
#print axioms mixedLabelCap
#print axioms cubicCap
end SixSpokeHigh
