import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option cbv.maxSteps 10000000
set_option exponentiation.threshold 2000

namespace PolymatroidInterval24

def p : Nat := 120341
def q : Nat := 79524000
def scale : Nat := 10^36

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

structure Bounds where
  l0 : Int
  h0 : Int
  l1 : Int
  h1 : Int
  l2 : Int
  h2 : Int
  deriving Repr

def zero : Bounds := ⟨0,0,0,0,0,0⟩

def add (a b : Bounds) : Bounds :=
  ⟨a.l0+b.l0,a.h0+b.h0,a.l1+b.l1,a.h1+b.h1,a.l2+b.l2,a.h2+b.h2⟩

def term (j lo hi : Nat) : Bounds :=
  let (l,h) : Int × Int := if j%2=0 then (lo,hi) else (- (hi:Int),- (lo:Int))
  let j1 : Int := j
  let j2 : Int := j*(j-1)
  ⟨l,h,l*j1,h*j1,l*j2,h*j2⟩

-- Computes (numerator,denominator) of C(601,37+a)/C(601,37).
def ratio : Nat → Nat × Nat
  | 0 => (1,1)
  | a+1 => let (n,d) := ratio a; (n*(564-a),d*(38+a))

-- Current magnitude interval is [lo,hi]/scale; j=k+i.
-- Sum exactly 81 terms, returning the last upper endpoint for the tail.
def loop (k b : Nat) : Nat → Nat → Nat → Nat → Bounds → Bounds × Nat
  | 0, i, lo, hi, a => (add a (term (k+i) lo hi),hi)
  | fuel+1, i, lo, hi, a =>
    let n := (562-i)*(601-b-i)*p
    let d := (i+1)*(b+i+1)*q
    loop k b fuel (i+1) (lo*n/d) (ceilDiv (hi*n) d) (add a (term (k+i) lo hi))

def one (k b w : Nat) : Bounds × Nat :=
  let (n,d) := ratio (b-37)
  let a := scale*w*n*p^k
  let den := d*q^k
  loop k b 80 0 (a/den) (ceilDiv a den) zero

def plus (a b : Bounds × Nat) : Bounds × Nat := (add a.1 b.1,a.2+b.2)

def total : Bounds × Nat :=
  plus (one 2 39 1) (plus (one 2 40 2) (plus (one 1 38 2)
    (plus (one 2 41 1) (plus (one 1 39 1) (one 0 37 1)))))

-- Tail ratio checks for beta >= 37. The ratio decreases with i and beta.
theorem tail_ratio : 10*(562-80)*(601-37-80)*p < (80+1)*(37+80+1)*q := by decide

theorem correction_tail : 600*p < q ∧ 3*564^2*2^1165*scale < 600^561 := by decide

def valid : Bool :=
  let (a,t) := total
  let e : Int := t*564^2+1
  a.l0-e > 10^24 && a.l1-e > -10^26 && a.h1+e < 10^26 && a.l2-e > 10^30

theorem interval_certificate : valid = true := by
  decide +kernel

#print axioms tail_ratio
#print axioms correction_tail
#print axioms interval_certificate

end PolymatroidInterval24
