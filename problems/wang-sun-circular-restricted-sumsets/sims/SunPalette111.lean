import Std
namespace SunPalette111

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, BEq, Repr

def mul (A B : Mat) : Mat := ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def add (A B : Mat) : Mat := ⟨A.a+B.a,A.b+B.b,A.c+B.c,A.d+B.d⟩
def sub (A B : Mat) : Mat := ⟨A.a-B.a,A.b-B.b,A.c-B.c,A.d-B.d⟩
def scale (s : Int) (A : Mat) : Mat := ⟨s*A.a,s*A.b,s*A.c,s*A.d⟩
def tr (A : Mat) : Int := A.a+A.d
def one : Mat := ⟨1,0,0,1⟩
def M (d : Int) : Mat := ⟨d,-1,d*(d-1),-d⟩
def U := M 1
def V := M 2
def R := mul U V
def H := mul R R
def Z (p q : Int) : Mat := ⟨p,q,2*p+2*q,-p⟩

theorem moment_constants :
    mul U U = one ∧ mul V V = scale 2 one ∧
    mul H H = scale (-4) one ∧
    mul (mul U H) U = scale (-1) H ∧
    mul (mul V H) V = scale (-2) H ∧
    mul (M 0) U = ⟨0,1,0,0⟩ ∧
    mul (M 1) V = R := by decide
theorem increment_constants :
    scale 2 (mul (M 2) U) = sub (scale 2 one) H ∧
    mul (M 3) V = add (sub (scale 2 one) H) (Z 0 1) ∧
    scale 2 (mul U (M 2)) = add (scale 2 one) H ∧
    mul V (M 3) = sub (add (scale 2 one) H) (Z 0 1) ∧
    scale 2 (mul (M 1) V) = add (scale 2 one) H ∧
    tr (mul (mul (M 0) U) (mul (mul (M 2) U) H)) = -4 ∧
    tr (mul (mul (M 1) V) (mul (mul (M 3) V) H)) = 0 := by decide

theorem conjugate_U (p q : Int) : mul (mul U (Z p q)) U = Z (-p-2*q) q := by
  simp [mul,U,M,Z]
  constructor <;> omega
theorem conjugate_V (p q : Int) : mul (mul V (Z p q)) V = scale 2 (Z p (-p-q)) := by
  simp [mul,V,M,Z,scale]
  constructor <;> omega
theorem anti_H (p q : Int) : add (mul (Z p q) H) (mul H (Z p q)) = scale 0 one := by
  simp [add,mul,Z,H,R,U,V,M,scale,one]
  constructor <;> omega
theorem run_involution (d b : Int) :
    (-2*(-2*d-b)-(3*d+2*b), 3*(-2*d-b)+2*(3*d+2*b)) = (d,b) := by
  congr 1 <;> omega

-- All matrices below are row-major. The high entries are stored minus turn count.
def mn (A B : Mat) : Mat := ⟨min (A.a+B.a) (A.b+B.c),min (A.a+B.b) (A.b+B.d),min (A.c+B.a) (A.d+B.c),min (A.c+B.b) (A.d+B.d)⟩
def mx (A B : Mat) : Mat := ⟨max (A.a+B.a) (A.b+B.c),max (A.a+B.b) (A.b+B.d),max (A.c+B.a) (A.d+B.c),max (A.c+B.b) (A.d+B.d)⟩
def minAll (A : Mat) : Int := min (min A.a A.b) (min A.c A.d)
def shift (A : Mat) (z : Int) : Mat := ⟨A.a-z,A.b-z,A.c-z,A.d-z⟩
def row (A : Mat) (n : Bool) : Int := if n then A.c+A.d else A.a+A.b
def col (A : Mat) (n : Bool) : Int := if n then A.b+A.d else A.a+A.c

def prefixOK (L H : Mat) (N : Bool) : Bool :=
  let W := sub H L
  row W N == -1 && row W (!N) >= -2 && row W (!N) <= 0 && col W false <= 0 && col W true <= 0 && min (col W false) (col W true) <= -1

def accepts (L H : Mat) : Bool := max H.a H.d - min L.a L.d <= -1

structure Info where
  sharedHigh : Bool
  old : Int
  bin : Bool
  ex : Int
  deriving DecidableEq, BEq, Repr
structure Turn where
  s : Int
  t : Int
  bin : Bool
  q : Int
  drift : Int
  nonsharedHigh : Bool
  info : Info
  lo : Mat
  hi : Mat
  deriving DecidableEq, BEq, Repr

def raw (p s t : Int) (bin i j : Bool) : List Int :=
  let a := if i then 0 else p
  let q0 := min s t
  let q1 := max s t
  let y := if j != bin then q1 else q0
  let z := min 0 t
  ([0,p,t].filter fun x => x != a && x != y).map fun x => x-z+(if bin then y-q0 else 0)

def listMin (xs : List Int) : Int := xs.foldl min 100
def listMax (xs : List Int) : Int := xs.foldl max (-100)
def matrixOf (f : Bool → Bool → Int) : Mat := ⟨f false false,f false true,f true false,f true true⟩
def makeTurn (p s t : Int) (e : Bool) : Turn :=
  let a := p-s
  let drift := min s t
  let q := max s t - drift
  let info : Info := ⟨s > t,a-drift,e,Int.ofNat (t-a).natAbs⟩
  ⟨s,t,e,q,drift,a != 0,info,matrixOf (fun i j => listMin (raw p s t e i j)),matrixOf (fun i j => listMax (raw p s t e i j))⟩

def legalTurn (p s t : Int) : Bool :=
  t != 0 && t != p && max p t - min 0 t <= 4 && (t-(p-s)).natAbs <= 2

def turns (p : Int) : List Turn :=
  [0,p].flatMap fun s =>
    ((List.range (p.toNat+9)).map fun n => Int.ofNat n-4).flatMap fun t =>
      if legalTurn p s t then [makeTurn p s t false, makeTurn p s t true] else []

def link (prev : Info) (s t : Int) : Bool × Bool × Bool :=
  let same := prev.sharedHigh == (s != 0)
  let good := same == prev.bin
  let rep := prev.old == t && prev.bin
  let allowed := prev.bin || prev.old != t
  (good,rep,allowed)

structure State where
  p : Int
  prev : Info
  lastgood : Bool
  lastrep : Bool
  parity : Bool
  drift : Int
  lo : Mat
  hi : Mat
  deriving DecidableEq, BEq, Repr

def initial (first : Turn) : State :=
  let z := minAll first.lo
  ⟨first.q,first.info,true,true,!first.bin,first.drift % 2,shift first.lo z,shift first.hi (z+1)⟩

-- None means disallowed transition. (bad=true) is an accepting terminal.
def step (p0 : Int) (first : Turn) (st : State) (turn : Turn) : Option (Bool × Option State) := do
  let (good,rep,allowed) := link st.prev turn.s turn.t
  if !allowed || (st.lastgood && !rep) || (good && !st.lastrep) ||
      (good && (st.prev.ex != 1 || turn.info.ex != 1)) ||
      col (sub st.hi st.lo) turn.nonsharedHigh > -1 then none else
    let L0 := mn st.lo turn.lo
    let z := minAll L0
    let L := shift L0 z
    let H := shift (mx st.hi turn.hi) (z+1)
    let par := st.parity != !turn.bin
    let dr := (st.drift+turn.drift) % 2
    let (endgood,endrep,endallow) := link turn.info first.s first.t
    let bad := turn.q == p0 && !par && dr == 0 && accepts L H && endgood && endallow && rep && turn.info.ex == 1 && first.info.ex == 1 && (!good || endrep)
    let st2 : State := ⟨turn.q,turn.info,good,rep,par,dr,L,H⟩
    some (bad, if prefixOK L H first.nonsharedHigh then some st2 else none)

def process (p0 : Int) (first : Turn) (st : State) : Bool × List State :=
  (turns st.p).foldl (fun (bad, succ) t =>
    match step p0 first st t with
    | none => (bad,succ)
    | some (b,none) => (bad||b,succ)
    | some (b,some n) => (bad||b,n::succ)) (false,[])

-- Fuel exhaustion returns false, never success.
def search (p0 : Int) (first : Turn) : Nat → List State → List State → Bool
  | 0, _, _ => false
  | _+1, [], _ => true
  | fuel+1, st::queue, seen =>
    let (bad,succ) := process p0 first st
    if bad then false else
      let (queue2,seen2) := succ.foldl (fun (q,s) n => if s.contains n then (q,s) else (n::q,n::s)) (queue,seen)
      search p0 first fuel queue2 seen2

def checkStart (p0 : Int) (first : Turn) : Bool :=
  if first.info.ex != 1 then true else
    let st := initial first
    if !prefixOK st.lo st.hi first.nonsharedHigh then true else search p0 first 1000 [st] [st]

def checkWidth (p : Int) : Bool := (turns p).all (checkStart p)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width_one : checkWidth 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width_two : checkWidth 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width_three : checkWidth 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem width_four : checkWidth 4 = true := by decide

#print axioms moment_constants
#print axioms increment_constants
#print axioms conjugate_U
#print axioms conjugate_V
#print axioms anti_H
#print axioms run_involution
#print axioms width_one
#print axioms width_two
#print axioms width_three
#print axioms width_four
end SunPalette111
