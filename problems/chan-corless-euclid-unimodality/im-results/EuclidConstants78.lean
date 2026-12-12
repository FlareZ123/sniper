import Std

/-! Independent kernel-computable nonnegative rational arithmetic for the
finite interval and Fourier-constant certificate. No native_decide or sorry.
The real/complex analytic implications are proved in the manuscript. -/
namespace Euclid78
structure Q where
  n : Nat
  d : Nat
  deriving Repr

def Q.red (n d : Nat) : Q := let g := Nat.gcd n d; ⟨n/g,d/g⟩
def q (n d : Nat) : Q := Q.red n d
instance (n : Nat) : OfNat Q n where ofNat := ⟨n,1⟩
instance : Add Q where add a b := Q.red (a.n*b.d+b.n*a.d) (a.d*b.d)
-- All uses of subtraction below have nonnegative mathematical difference.
instance : Sub Q where sub a b := Q.red (a.n*b.d-b.n*a.d) (a.d*b.d)
instance : Mul Q where mul a b := Q.red (a.n*b.n) (a.d*b.d)
instance : Div Q where div a b := Q.red (a.n*b.d) (a.d*b.n)
instance : Pow Q Nat where pow a k := Q.red (a.n^k) (a.d^k)
def Q.le (a b : Q) : Bool := a.n*b.d <= b.n*a.d
def Q.lt (a b : Q) : Bool := a.n*b.d < b.n*a.d
def Q.min (a b : Q) : Q := if a.le b then a else b
def Q.max (a b : Q) : Q := if a.le b then b else a
def Q.absDiff (a b : Q) : Q := if a.le b then b-a else a-b

def delta : Q := q 1 8
def K : Q := q 4 3
def tailL : Q := 100000000
def N0 : Q := 16384

def bp (r : Q) : Q := r / (1+r)^2
def bmax (l u : Q) : Q :=
  if l.le 1 && (1 : Q).le u then q 1 4 else (bp l).max (bp u)

structure State where
  l : Q
  u : Q
  m : Q
  v : Q
  k : Q
  rl : Q
  ru : Q
  ml : Q
  mu : Q
  vl : Q
  vu : Q
  ok : Bool
  deriving Repr

def step (s : Nat) (z : State) : State := Id.run do
  let ⟨l,u,m,v,k,rl,ru,ml,mu,vl,vu,ok⟩ := z
  let theta : Q := q (2^s) 1 * delta
  let c : Q := 1-theta^2/8
  let (A,B,C,nl,ok') := if s < 4 then
    let A := (2 : Q).min (1+u/((1+u)*c))
    let B := bmax l u/c^2
    let C := B*(1 : Q).min ((((1 : Q).absDiff l/(1+l)).max ((1 : Q).absDiff u/(1+u))+theta/2)/c)
    (A,B,C,l*(1+l)*c, ok && (0 : Q).lt c && c.le 1 && theta.le 1)
  else
    let A := 2+1/(l-1)
    let B := l/(l-1)^2
    let C := B*(l+1)/(l-1)
    (A,B,C,l*(l-1),ok && (1 : Q).lt l)
  let r := q (2^s) 2
  let al := 2-1/(1+rl)
  let au := 2-1/(1+ru)
  let bl := (bp rl).min (bp ru)
  let bu := bmax rl ru
  return ⟨nl,u*(1+u),A*m/2,A*v/2+B*r*m^2,A*k/2+3*B*r*m*v+C*(q (2^s) 1*r)*m^3,
    rl*(1+rl),ru*(1+ru),al*ml/2,au*mu/2,al*vl/2+bl*r*ml^2,au*vu/2+bu*r*mu^2,ok'⟩

def checkCell (i : Nat) : Bool := Id.run do
  let lo := q 3 4 + q i 40
  let hi := lo+q 1 40
  let z := (List.range 6).foldl (fun st s => step s st) ⟨lo,hi,1,0,0,lo,hi,1,1,0,0,true⟩
  let incM := q 16 15 / tailL
  let incV := (q 16 15+64*q 8 7)/tailL
  let incK := (2*q 16 15+192*q 8 7+8192*q 4 3)/tailL
  return z.ok && tailL.le z.l && (17 : Q).le tailL && (z.m+incM).lt 1 && (z.v+incV).lt 1 &&
    (z.k+incK).lt K && K.lt 2 && (q 21 100).le (z.vl*(1-q 8 15/tailL)) && (z.vu+incV).le (q 2 5)

def mu3 (x : Q) : Q × Q := (List.range 3).foldl (fun (m,y) _ => (m*(1-1/(2*(1+y))),y*(1+y))) (1,x)
def checkMu (x target : Q) : Bool := let (m,y) := mu3 x; (2 : Q).le y && target.lt (m*(1-1/y))

def checkFourier : Bool := Id.run do
  let c := q 3 100
  let eps := K*delta/6
  let A := q 21 200+eps
  let B := q 21 200-eps
  let Amax := q 1 5+eps
  let z := q 11 4
  return ((mu3 (q 3 4)).1.lt (q 1 2)) && checkMu 2 (q 3 4) && checkMu (q 147 128) (q 3 5) &&
    c.le (q 3 10*q 4 9*(q 23 48)^2) && (0 : Q).lt B && (25 : Q).le (A*N0*delta^2) &&
    (q 49 100).le (q 1 2-(2*delta)^2/24) && (q 12 25).le (q 49 100*(q 99 100)^2) &&
    (q 1 5/(2 : Q)^25).lt (q 1 100) && (q 51 5/(2 : Q)^25).lt (q 1 100) &&
    (q 5 24/q 12 25*K^2*A^2/(B^5*N0)).lt (q 1 3) && (z^2).le (c*N0*delta^2) &&
    ((2*z+2/z)/((q 8 3)^7*(1+q 9 16))).lt (q 1 200) &&
    (q 1 2/q 12 25*(Amax/c)^2*q 1 200).lt (q 1 3) && (400 : Q).le (c*N0) &&
    (2 : Q).lt (c*N0) && Amax.lt (q 1 4) && (8*4/q 12 25*(q 1 4)^2).lt 5 &&
    (5*N0^2/(2 : Q)^400).lt (q 1 100)

set_option maxRecDepth 100000
set_option exponentiation.threshold 500
set_option maxHeartbeats 0

theorem grid_ok : (List.range 50).all checkCell = true := by rfl
theorem fourier_ok : checkFourier = true := by rfl
#print axioms grid_ok
#print axioms fourier_ok
end Euclid78
