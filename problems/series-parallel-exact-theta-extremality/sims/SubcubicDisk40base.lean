import Std
namespace SubcubicDisk40
abbrev Q := Rat
structure C where
  re : Q
  im : Q
  deriving Repr

def zero : C := ⟨0,0⟩
def one : C := ⟨1,0⟩
def add (a b : C) : C := ⟨a.re+b.re,a.im+b.im⟩
def sub (a b : C) : C := ⟨a.re-b.re,a.im-b.im⟩
def mul (a b : C) : C := ⟨a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re⟩
def scl (a : C) (x : Q) : C := ⟨x*a.re,x*a.im⟩
def cj (a : C) : C := ⟨a.re,-a.im⟩
def nsq (a : C) : Q := a.re*a.re+a.im*a.im

def isum (a b : C) : C := mul a (cj b)

structure Five where
  a : Q
  b : Q
  c : Q
  d : Q
  e : Q
  deriving Repr

def bern (p : Five) : Five :=
  ⟨p.a,p.a+p.b/4,p.a+p.b/2+p.c/6,p.a+3*p.b/4+p.c/2+p.d/4,p.a+p.b+p.c+p.d+p.e⟩

def mid (p : Five) : Q := (p.a+4*p.b+6*p.c+4*p.d+p.e)/16

def left (p : Five) : Five :=
  ⟨p.a,(p.a+p.b)/2,(p.a+2*p.b+p.c)/4,(p.a+3*p.b+3*p.c+p.d)/8,mid p⟩

def right (p : Five) : Five :=
  ⟨mid p,(p.b+3*p.c+3*p.d+p.e)/8,(p.c+2*p.d+p.e)/4,(p.d+p.e)/2,p.e⟩

def posAll (p : Five) : Bool :=
  decide (0 < p.a) && decide (0 < p.b) && decide (0 < p.c) && decide (0 < p.d) && decide (0 < p.e)

def positive (p : Five) : Nat → Bool
  | 0 => posAll p
  | n+1 => posAll p || (positive (left p) n && positive (right p) n)

def chart (h0 : Q) (h1 h2 : C) : Five :=
  ⟨h0+2*h1.re+2*h2.re,-4*h1.im-8*h2.im,2*h0-12*h2.re,-4*h1.im+8*h2.im,h0-2*h1.re+2*h2.re⟩

def allCharts (h0 : Q) (h1 h2 : C) : Nat → Bool
  | 0 => true
  | n+1 => positive (bern (chart h0 h1 h2)) 2 && allCharts h0 ⟨-h1.im,h1.re⟩ ⟨-h2.re,-h2.im⟩ n

structure Disc where
  cx : Int
  cy : Int
  rad : Nat
  cup : Nat
  deriving Repr

def R : Q := 17/10
def N : Nat := 1024
def delta : Q := R / (N : Q)
def midpoint (sgn : Int) (i : Nat) : C :=
  let s : Q := (2*(i:Q)+1)/(2*(N:Q))
  let d := 1+s*s
  ⟨R*(Rat.ofInt sgn)*(1-s*s)/d,2*R*s/d⟩

def check (sgn : Int) (i : Nat) (disc : Disc) : Bool :=
  let c : C := ⟨Rat.ofInt disc.cx / 10000,Rat.ofInt disc.cy / 10000⟩
  let r : Q := (disc.rad:Q)/10000
  let C0 : Q := (disc.cup:Q)/1000000
  let M := C0+r
  let w := midpoint sgn i
  let e := scl (cj w) (-1/(R*R))
  let L1 := r-C0*delta/(R*R)-r/R
  let L2 := r-C0*C0*delta/(R*R)-(2*C0*r+r*r)/R
  if !(decide (nsq c ≤ C0*C0) && decide (nsq c ≤ r*r) && decide (nsq (sub one c) ≤ r*r) && decide (M*M < R) && decide (0 < L1) && decide (nsq (sub (mul e c) c) < L1*L1) && decide (0 < L2) && decide (nsq (sub (mul e (mul c c)) c) < L2*L2)) then false else
  let w2 := mul w w
  let w4 := mul w2 w2
  let z0 := c
  let z1 : C := ⟨r,0⟩
  let s0 := mul c c
  let s1 := scl c (2*r)
  let s2 : C := ⟨r*r,0⟩
  let D0 := add w4 (mul w s0)
  let D1 := mul w s1
  let D2 := mul w s2
  let P0 := sub (add (scl (mul w2 z0) 2) (mul (sub w one) s0)) (mul c D0)
  let P1 := sub (add (scl (mul w2 z1) 2) (mul (sub w one) s1)) (mul c D1)
  let P2 := sub (mul (sub w one) s2) (mul c D2)
  let H0 := r*r*(nsq D0+nsq D1+nsq D2)-(nsq P0+nsq P1+nsq P2)
  let H1 := sub (scl (add (isum D1 D0) (isum D2 D1)) (r*r)) (add (isum P1 P0) (isum P2 P1))
  let H2 := sub (scl (isum D2 D0) (r*r)) (isum P2 P0)
  let Dmax := R*R*R*R+R*M*M
  let Pmax := 2*R*R*M+(R+1)*M*M+C0*Dmax
  let dD := (4*R*R*R+M*M)*delta
  let dP := (4*R*M+M*M)*delta+C0*dD
  let eps := 2*r*r*Dmax*dD+2*Pmax*dP
  allCharts (H0-eps) H1 H2 4

def runOK (sgn : Int) (start stop : Nat) (d : Disc) : Bool :=
  (List.range' start (stop-start)).all (fun i => check sgn i d)
