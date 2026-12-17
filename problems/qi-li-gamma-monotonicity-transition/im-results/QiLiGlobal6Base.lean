import Std

/-! Independent finite rational arithmetic certificate for the all-parameter
Qi--Li critical-point theorem.  The analytic interpretation (Binet bounds,
monotonicity and change of variables) is in global-critical-agent6.md.
No Real/Gamma axioms or claimed analytic formalization are used here. -/
namespace QiLiGlobal6
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def scale : Int := 2^32
def smallScale : Int := 2^8

def cdiv (a b : Int) : Int := -((-a) / b)

structure I where
  lo : Int
  hi : Int
  deriving Repr, DecidableEq

def pt (a : Int) : I := ⟨a,a⟩
def frac (a b : Int) : I := ⟨a*scale/b,cdiv (a*scale) b⟩
def num (a : Int) : I := pt (a*scale)
def add (a b : I) : I := ⟨a.lo+b.lo,a.hi+b.hi⟩
def neg (a : I) : I := ⟨-a.hi,-a.lo⟩
def sub (a b : I) : I := add a (neg b)
def mul (a b : I) : I :=
  let p := a.lo*b.lo; let q := a.lo*b.hi
  let r := a.hi*b.lo; let s := a.hi*b.hi
  ⟨min (min p q) (min r s) / scale, cdiv (max (max p q) (max r s)) scale⟩
def inv (a : I) : Option I :=
  if a.lo > 0 then some ⟨scale*scale/a.hi,cdiv (scale*scale) a.lo⟩ else none

def div (a b : I) : Option I := do
  let u ← inv b
  pure (mul a u)

def pow (a : I) : Nat → I
  | 0 => num 1
  | n+1 => mul (pow a n) a

instance : Add I := ⟨add⟩
instance : Sub I := ⟨sub⟩
instance : Mul I := ⟨mul⟩
instance : Neg I := ⟨neg⟩

-- Enclosure from 8 positive atanh-series terms and an outward tail.
def logReduced (p q : Int) : I :=
  let u := frac (p-q) (p+q)
  let u2 := u*u
  let (a,_) := (List.range 8).foldl (fun (a,z) j =>
    (a+z*frac 2 (2*Int.ofNat j+1),z*u2)) (num 0,u)
  a+⟨0,cdiv scale (3^16)⟩

def log2 : I := logReduced 2 1

def logPoint (a : Int) : Option I :=
  let e := Nat.log2 a.toNat - 32
  let q := scale * Int.ofNat (2^e)
  if scale ≤ a ∧ q ≤ a ∧ a ≤ 2*q then
    some (logReduced a q + num (Int.ofNat e)*log2)
  else none

def logI (a : I) : Option I := do
  let l ← logPoint a.lo
  let h ← logPoint a.hi
  pure ⟨l.lo,h.hi⟩

def atanBounds (n : Int) : I :=
  let a := (List.range 8).foldl (fun a j =>
    a + frac (if j%2=0 then 1 else -1) ((2*Int.ofNat j+1)*n^(2*j+1))) (num 0)
  a+⟨0,cdiv scale (17*n^17)⟩

def piI : I := num 16 * atanBounds 5 - num 4 * atanBounds 239

def halfLog2Pi : Option I := do
  let l ← logI (num 2*piI)
  pure (l*frac 1 2)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def bern : List (Int × Int) := [(1,6),(-1,30),(1,42)]

def stirTerm (w : I) (r j : Nat) : I :=
  let (a,b) := bern[j-1]!
  let c := frac (a*(if r%2=0 then 1 else -1)*Int.ofNat (fact (2*j-2+r)))
                (b*Int.ofNat (fact (2*j)))
  c*pow w (2*j-1+r)

def stir (w : I) (r : Nat) : I :=
  let a := (List.range 2).foldl (fun s j => s+stirTerm w r (j+1)) (num 0)
  let t := stirTerm w r 3
  a+⟨min 0 t.lo,max 0 t.hi⟩

structure Jet where
  l : I
  p : I
  p1 : I
  p2 : I
  deriving Repr

def gammaPoint (a : Int) : Option Jet := do
  let x := pt a
  let w ← inv x
  let lx ← logI x
  let c ← halfLog2Pi
  let half := frac 1 2
  pure ⟨(x-half)*lx-x+c+stir w 0,
        lx-w*half+stir w 1,
        w+w*w*half+stir w 2,
        -(w*w)-w*w*w+stir w 3⟩

def gammaBox (x : I) : Option Jet := do
  let a ← gammaPoint x.lo
  let b ← gammaPoint x.hi
  pure ⟨⟨a.l.lo,b.l.hi⟩,⟨a.p.lo,b.p.hi⟩,⟨b.p1.lo,a.p1.hi⟩,⟨a.p2.lo,b.p2.hi⟩⟩

def chi (a : Int) : Option I := do
  if a=0 then pure (num 1) else
    let y := pt a
    let l ← logI (num 1+y)
    div ((num 1+y)*l) y

-- All fields are integers on the grid 2^-24, except -1 denotes no-root.
structure Cell where
  xl : Int
  xh : Int
  yl : Int
  yh : Int
  deriving Repr

inductive Mode where
  | domain | left | middle | right
  deriving DecidableEq

def cellCheck (mode : Mode) (c : Cell) : Option Bool := do
  let x := I.mk (c.xl*smallScale) (c.xh*smallScale)
  if x.lo < 3*scale ∨ x.lo ≥ x.hi ∨ x.hi > 32*scale then return false
  let j ← gammaBox x
  let h := x*(x-num 1)
  if mode = .domain then
    return decide (0 < (j.l*(num 2*x-num 1)-h*j.p).lo)
  let q ← div (h*j.p) j.l
  if q.lo ≤ 0 then return false
  if c.yl = -1 ∧ c.yh = -1 then
    return decide (q.lo > 2*x.hi-scale)
  let y := I.mk (c.yl*smallScale) (c.yh*smallScale)
  if y.lo < 0 ∨ y.lo > y.hi ∨ y.hi > x.hi-scale then return false
  let cl ← chi y.lo
  let ch ← chi y.hi
  if y.lo ≠ 0 ∧ (pt q.hi*cl).hi+y.lo > 2*x.lo-scale then return false
  if y.hi ≠ x.hi-scale ∧ (pt q.lo*ch).lo+y.hi < 2*x.hi-scale then return false
  let v := num 1+y
  let k := num 2*x-num 1-y
  let p := num 2*h*v+y*(v*v-num 4*x*x)
  let s1 := j.p1*h*v*k-j.p*p
  let s2 := j.p2*h*h*v*v*k-j.p*y*(num 4*x*((x*x+num 3*x)*y-num 3*h)-num 2*y*v*v*v)
  return match mode with
    | .left => decide (s1.hi < 0)
    | .right => decide (s1.lo > 0)
    | .middle => decide (s2.lo > 0)
    | .domain => false

def checked (mode : Mode) (c : Cell) : Bool := cellCheck mode c == some true

def cover (a b : Int) : List Cell → Bool
  | [] => a==b
  | c::cs => (c.xl==a) && decide (c.xl<c.xh) && cover c.xh b cs

def bandCheck (mode : Mode) (lo hi : Int) (cells : List Cell) : Bool :=
  cover lo hi cells && cells.all (checked mode)
