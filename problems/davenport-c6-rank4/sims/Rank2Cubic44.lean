import Std

namespace Rank2Cubic44

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Encoding x+5*y for (x,y) in F_5^2. -/
def va (x y : Nat) : Nat := ((x % 5 + y % 5) % 5) + 5 * ((x / 5 + y / 5) % 5)
def vn (x : Nat) : Nat := ((5 - x % 5) % 5) + 5 * ((5 - x / 5) % 5)
def v3 (x y z : Nat) : Nat := va (va x y) z
def v4 (x y z w : Nat) : Nat := va (v3 x y z) w

/-- Centered odd cubic at total T=(1,0), a=3*(1-3*c). -/
structure Poly where
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  deriving DecidableEq, Repr

def aa (q : Poly) : Nat := (3 * ((6 - (3*q.c)%5)%5))%5

def eval (q : Poly) (s : Nat) : Nat :=
  let x := (s%5+2)%5
  let y := s/5
  (aa q*x + q.b*y + q.c*x*x*x + q.d*x*x*y + q.e*x*y*y + q.f*y*y*y)%5

def root (q : Poly) (s : Nat) : Bool := eval q (vn s) == 0

def tri (q : Poly) (u v w : Nat) : Nat :=
  let x:=u%5; let y:=u/5
  let z:=v%5; let t:=v/5
  let a:=w%5; let b:=w/5
  (q.c*x*z*a + 2*q.d*(x*z*b+x*t*a+y*z*a) +
   2*q.e*(x*t*b+y*z*b+y*t*a) + q.f*y*t*b)%5

def good (q : Poly) (u v w : Nat) : Bool := tri q u v w == 1

structure Row where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def rs (r : Row) : Nat := v4 r.a r.b r.c r.d

def nonzero : List Nat := (List.range 25).drop 1

def ge (n : Nat) : List Nat := nonzero.filter (fun x => n <= x)

def sortedRows (q : Poly) : List Row :=
  nonzero.flatMap fun a => (ge a).flatMap fun b =>
  ((ge b).filter (fun c => good q a b c)).flatMap fun c =>
  ((ge c).filter (fun d => good q a b d && good q a c d && good q b c d && root q (v4 a b c d))).map
    fun d => {a,b,c,d}

def orientations (r : Row) : List Row :=
  [⟨r.a,r.b,r.c,r.d⟩,⟨r.a,r.b,r.d,r.c⟩,⟨r.a,r.c,r.b,r.d⟩,
   ⟨r.a,r.c,r.d,r.b⟩,⟨r.a,r.d,r.b,r.c⟩,⟨r.a,r.d,r.c,r.b⟩]

def pair4 (q : Poly) (a b c d : Nat) : Bool := root q (va a c) && root q (va a d) && root q (va b c) && root q (va b d)

def abOK (q : Poly) (a b : Row) : Bool :=
  root q (va (rs a) (rs b)) &&
  pair4 q (va a.a a.b) (va a.c a.d) (va b.a b.b) (va b.c b.d) &&
  pair4 q (va a.a a.c) (va a.b a.d) (va b.a b.c) (va b.b b.d) &&
  pair4 q (va a.a a.d) (va a.b a.c) (va b.a b.d) (va b.b b.c)

def cross (q : Poly) (a b z : Nat) : Bool := good q a b z && root q (v3 a b z)

def mask0 (q : Poly) (a b : Row) : List Nat := nonzero.filter fun z =>
  cross q a.a b.a z && cross q a.b b.b z && cross q a.c b.c z && cross q a.d b.d z

def mask1 (q : Poly) (a b : Row) : List Nat := nonzero.filter fun z =>
  cross q a.a b.b z && cross q a.b b.a z && cross q a.c b.d z && cross q a.d b.c z

def mask2 (q : Poly) (a b : Row) : List Nat := nonzero.filter fun z =>
  cross q a.a b.c z && cross q a.b b.d z && cross q a.c b.a z && cross q a.d b.b z

def mask3 (q : Poly) (a b : Row) : List Nat := nonzero.filter fun z =>
  cross q a.a b.d z && cross q a.b b.c z && cross q a.c b.b z && cross q a.d b.a z

def extendable (q : Poly) (a b : Row) : Bool :=
  let s := va 4 (vn (va (rs a) (rs b))) -- Y=-T=(4,0)
  let l0:=mask0 q a b; let l1:=mask1 q a b; let l2:=mask2 q a b; let l3:=mask3 q a b
  l0.any fun x => l1.any fun y => l2.any fun z => l3.contains (va s (vn (v3 x y z)))

def bad (q : Poly) : Bool :=
  let rows := sortedRows q
  rows.any fun a => rows.any fun b0 => (orientations b0).any fun b => abOK q a b && extendable q a b

def scaleShift (q : Poly) (k l : Nat) : Poly :=
  ⟨(aa q*k+q.b*l)%5, q.c,
    (3*q.c*k+q.d*l)%5,
    (3*q.c*k*k+2*q.d*k*l+q.e*l*l)%5,
    (q.c*k*k*k+q.d*k*k*l+q.e*k*l*l+q.f*l*l*l)%5⟩

def normal (q : Poly) : Bool :=
  if q.c != 0 then q.d == 0 && (q.b == 1 || (q.b == 0 && (q.f == 1 || (q.f == 0 && q.e <= 2))))
  else if q.d != 0 then q.d == 1 && q.e == 0
  else if q.e != 0 then (q.e == 1 || q.e == 2) && q.f == 0
  else if q.f != 0 then q.f == 1 && q.b == 0
  else q.b == 0

def params : List Poly := (List.range 5).flatMap fun b => (List.range 5).flatMap fun c =>
  (List.range 5).flatMap fun d => (List.range 5).flatMap fun e => (List.range 5).map fun f => ⟨b,c,d,e,f⟩

def normals : List Poly := params.filter normal

#eval normals.length
#eval bad ⟨1,1,0,0,0⟩
#eval normals.all (fun q => !bad q)

theorem normal_count : normals.length = 169 := by decide

theorem every_normalized : params.all (fun q => (List.range 5).any (fun k => ((List.range 5).drop 1).any (fun l => normal (scaleShift q k l)))) = true := by decide

theorem case_test : bad ⟨1,1,0,0,0⟩ = false := by decide

#print axioms normal_count
#print axioms every_normalized
#print axioms case_test

end Rank2Cubic44
