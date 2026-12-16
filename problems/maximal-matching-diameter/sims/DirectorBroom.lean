import Std

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace DirectorBroom
abbrev Stats := Nat × Nat

def addStats (a b : Stats) : Stats := (a.1+b.1, a.2+b.2)
def mulStats (a b : Stats) : Stats := (a.1*b.1, a.2*b.1+a.1*b.2)
def timesZ (a : Stats) : Stats := (a.1,a.2+a.1)
def advance (a : Stats × Stats × Stats) : Stats × Stats × Stats :=
  (a.2.1, a.2.2, timesZ (addStats a.1 a.2.1))
def stats (n : Nat) : Stats := (Nat.rec (motive := fun _ => Stats × Stats × Stats) ((1,0),(1,0),(1,1)) (fun _ a => advance a) n).1

def det (a b : Stats) : Int := Int.ofNat (a.2*b.1) - Int.ofNat (b.2*a.1)
def coefficients (a b : Nat) : Int × Int × Int :=
  let x := mulStats (stats a) (stats b)
  let y := addStats (mulStats (stats (a-1)) (stats b)) (mulStats (stats a) (stats (b-1)))
  let u := stats (a+b-1)
  let v := addStats u (stats (a+b-2))
  let A := det x u
  let B := det x v + det y u
  let C := det y v
  (A, 2*A+B, A+B+C)

def checkPair (a b : Nat) : Bool :=
  let z := coefficients a b
  decide (0 ≤ z.1 ∧ 0 ≤ z.2.1 ∧ 0 < z.2.2)

def finiteCheck : Bool := (List.range 48).all (fun i => (List.range 48).all (fun j => checkPair (i+2) (j+2)))
theorem finiteCheck_ok : finiteCheck = true := by decide +kernel
theorem finite_pair (a b : Nat) (ha : 2 ≤ a) (ha' : a < 50) (hb : 2 ≤ b) (hb' : b < 50) :
    let z := coefficients a b
    0 ≤ z.1 ∧ 0 ≤ z.2.1 ∧ 0 < z.2.2 := by
  have ha'' : a-2 ∈ List.range 48 := List.mem_range.mpr (by omega)
  have hb'' : b-2 ∈ List.range 48 := List.mem_range.mpr (by omega)
  have h := List.all_eq_true.mp finiteCheck_ok (a-2) ha''
  have h' := List.all_eq_true.mp h (b-2) hb''
  rw [show a-2+2 = a by omega, show b-2+2 = b by omega] at h'
  exact of_decide_eq_true h'

theorem shifted_positive (A B C x : Int) (ha : 0 ≤ A) (hb : 0 ≤ B) (hc : 0 < C) (hx : 0 ≤ x) :
    0 < A*x*x+B*x+C := by
  have p := Int.mul_nonneg (Int.mul_nonneg ha hx) hx
  have q := Int.mul_nonneg hb hx
  omega

theorem finite_shifted_positive (a b : Nat) (ha : 2 ≤ a) (ha' : a < 50) (hb : 2 ≤ b) (hb' : b < 50) (x : Int) (hx : 0 ≤ x) :
    let z := coefficients a b
    0 < z.1*x*x+z.2.1*x+z.2.2 := by
  obtain ⟨h1,h2,h3⟩ := finite_pair a b ha ha' hb hb'
  exact shifted_positive _ _ _ _ h1 h2 h3 hx

#print axioms finiteCheck_ok
#print axioms finite_pair
#print axioms shifted_positive
#print axioms finite_shifted_positive

-- Exact rational interval operations. Only positive divisors occur in this certificate.
structure Interval where
  lo : Rat
  hi : Rat

def point (q : Rat) : Interval := ⟨q,q⟩
def plus (a b : Interval) : Interval := ⟨a.lo+b.lo,a.hi+b.hi⟩
def minus (a b : Interval) : Interval := ⟨a.lo-b.hi,a.hi-b.lo⟩
def lesser (a b : Rat) : Rat := if a ≤ b then a else b
def greater (a b : Rat) : Rat := if a ≤ b then b else a
def times (a b : Interval) : Interval :=
  let p := a.lo*b.lo; let q := a.lo*b.hi; let r := a.hi*b.lo; let s := a.hi*b.hi
  ⟨lesser (lesser p q) (lesser r s), greater (greater p q) (greater r s)⟩
def divide (a b : Interval) : Interval := times a ⟨1/b.hi,1/b.lo⟩
instance : Add Interval := ⟨plus⟩
instance : Sub Interval := ⟨minus⟩
instance : Mul Interval := ⟨times⟩
instance : Div Interval := ⟨divide⟩
instance : OfNat Interval n := ⟨point (Rat.ofInt (Int.ofNat n))⟩
def r : Interval := ⟨132471795/100000000,132471796/100000000⟩
def ell : Interval := (r+1)/(2*r+3)
def gamma : Interval := 2*ell+r/(r+1)*ell-1-(2*r)/(2*r+3)*ell
def eps : Rat := 1/100000
def e : Interval := ⟨-eps,eps⟩
def largeT : Interval := 1/r+e
def largeD : Interval := ell+2*e

def alpha (n : Nat) : Rat := Rat.ofInt (Int.ofNat (stats n).2) / Rat.ofInt (Int.ofNat (stats n).1)
def tratio (n : Nat) : Rat := Rat.ofInt (Int.ofNat (stats (n-1)).1) / Rat.ofInt (Int.ofNat (stats n).1)
def delta (n : Nat) : Rat := alpha n-alpha (n-1)
def intervalCheck (L ta tb td da db dd : Interval) : Bool :=
  let T := ta+tb
  let R := 1+td
  let U := ta*da+tb*db
  let V := td*dd
  let H := L*(2+T+R)+V-U
  let G := L+V/(1+R)-U/(1+T)
  decide (0 ≤ L.lo ∧ 0 ≤ H.lo ∧ 0 < G.lo ∧ 0 < (1+R).lo ∧ 0 < (1+T).lo)
def mixedCheck (a : Nat) : Bool :=
  let L := point (alpha a) - point (Rat.ofInt (Int.ofNat (a-1)))*ell+2*e
  intervalCheck L (point (tratio a)) largeT largeT (point (delta a)) largeD largeD

theorem root_bracket : r.lo*r.lo*r.lo-r.lo-1 < 0 ∧ 0 < r.hi*r.hi*r.hi-r.hi-1 := by decide +kernel

def powRat (a : Rat) (n : Nat) : Rat := Nat.rec 1 (fun _ z => z*a) n

theorem error_bounds :
  4*powRat (2/3) 49*(7+2*49)/(1-4*powRat (2/3) 49) < eps ∧
  4*(powRat (2/3) 49+powRat (2/3) 50)/(1-4*powRat (2/3) 50) < eps := by decide +kernel

theorem mixed_check_ok : (List.range 48).all (fun i => mixedCheck (i+2)) = true := by decide +kernel

theorem large_check_ok : intervalCheck (ell+gamma+3*e) largeT largeT largeT largeD largeD largeD = true := by decide +kernel

#print axioms root_bracket
#print axioms error_bounds
#print axioms mixed_check_ok
#print axioms large_check_ok

end DirectorBroom
