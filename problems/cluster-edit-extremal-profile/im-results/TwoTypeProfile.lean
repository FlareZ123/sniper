import Std

/- Exact finite certificate for the mixed two-type graphon profile.
   Executable Lean checker; the real Bernstein positivity argument is
   in the manuscript. This file is not a kernel-formalized real theorem. -/
namespace ClusterTwoType
abbrev E := Nat × Nat × Nat × Nat
abbrev Term := E × Int
abbrev Poly := List Term

def one : Poly := [((0,0,0,0),1)]
def P : Poly := [((1,0,0,0),1)]
def R : Poly := [((0,1,0,0),1)]
def S : Poly := [((0,0,1,0),1)]
def v : Poly := [((0,0,0,1),1)]
def add (p q : Poly) : Poly := p ++ q
def scale (c : Int) (p : Poly) : Poly := p.map fun (e,a) => (e,c*a)
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def eadd (i j : E) : E := (i.1+j.1,i.2.1+j.2.1,i.2.2.1+j.2.2.1,i.2.2.2+j.2.2.2)
def mul (p q : Poly) : Poly := p.flatMap fun (e,a) => q.map fun (f,b) => (eadd e f,a*b)
def sq (p : Poly) : Poly := mul p p
def cube (p : Poly) : Poly := mul (sq p) p
local infixl:65 " +p " => add
local infixl:65 " -p " => sub
local infixl:70 " *p " => mul

def ix (e d : E) : Nat := ((e.1*(d.2.1+1)+e.2.1)*(d.2.2.1+1)+e.2.2.1)*(d.2.2.2+1)+e.2.2.2
def fits (e d : E) : Bool := e.1<=d.1 && e.2.1<=d.2.1 && e.2.2.1<=d.2.2.1 && e.2.2.2<=d.2.2.2
def grid (d : E) : List E := (List.range (d.1+1)).flatMap fun i => (List.range (d.2.1+1)).flatMap fun j => (List.range (d.2.2.1+1)).flatMap fun k => (List.range (d.2.2.2+1)).map fun l => (i,j,k,l)
def densify (p : Poly) (d : E) : Array Int := Id.run do
  let mut a := Array.replicate ((d.1+1)*(d.2.1+1)*(d.2.2.1+1)*(d.2.2.2+1)) (0:Int)
  for (e,c) in p do
    let i := ix e d
    a := a.set! i (a[i]! + c)
  return a
def normal (p : Poly) (d : E) : Poly :=
  let a := densify p d
  (grid d).filterMap fun e => let c := a[ix e d]!; if c == 0 then none else some (e,c)

def A : Poly := R *p v
def B : Poly := S
def d : Poly := A +p B
def cross : Poly := scale 4 (one +p S) -p scale 3 (sq (one +p S))
def Q : Poly :=
  cube A *p sq (one +p P) *p (one -p P) +p
  cube B *p sq (one -p R) *p (one +p R) +p
  sq A *p B *p (scale 2 (sq (one +p S)) +p (one +p P) *p cross) +p
  A *p sq B *p (scale 2 (sq (one +p S)) +p (one -p R) *p cross)
def H : Poly := sq d -p P *p sq A -p R *p sq S *p (sq v +p sq (one -p v))
def Fraw : Poly := scale 2 Q *p cube d -p sq H *p (scale 3 (sq d) -p H)
def baseDeg : E := (3,6,7,6)
def F : Poly := normal Fraw baseDeg

def signed (a : Int) (n : Nat) : Int := if n%2==0 then a else -a
def guard (i : Nat) (e : E) : Bool :=
  let (_,r,s,_) := e
  if i==0 then r>=1 else if i==1 then r>=1 && s + 2*r >= 8 else 2*r + s >= 6

def transform (i : Nat) (a : Term) : Term :=
  let ((p,r,s,w),c) := a
  if i==0 then ((p,r-1,s,w),c)
  else if i==1 then ((p,r-1,s + 2*r - 8,w),signed c p)
  else ((p,2*r + s - 6,2 * p + s,w),signed c p)

def boxDeg (i : Nat) : E := if i<2 then (3,5,7,6) else (3,9,9,6)
def valid (i : Nat) : Bool := F.all (fun a => guard i a.1 && fits (transform i a).1 (boxDeg i))
def choose (n k : Nat) : Nat := if k>n then 0 else (List.range k).foldl (fun a i => a*(n-i)) 1 / (List.range k).foldl (fun a i => a*(i+1)) 1
def factor (n : Nat) : Nat := (List.range (n+1)).foldl (fun a k => Nat.lcm a (choose n k)) 1
def getE (e : E) (j : Nat) : Nat := if j==0 then e.1 else if j==1 then e.2.1 else if j==2 then e.2.2.1 else e.2.2.2
def putE (e : E) (j k : Nat) : E := if j==0 then (k,e.2) else if j==1 then (e.1,k,e.2.2) else if j==2 then (e.1,e.2.1,k,e.2.2.2) else (e.1,e.2.1,e.2.2.1,k)
def step (a : Array Int) (d : E) (j : Nat) : Array Int := Id.run do
  let n := getE d j
  let M := factor n
  let w := (List.range (n+1)).toArray.map fun k => (List.range (k+1)).toArray.map fun i => (choose k i)*(M/choose n i)
  let mut b := #[]
  for e in grid d do
    let k := getE e j
    let mut x : Int := 0
    for i in [:k+1] do
      x := x + Int.ofNat w[k]![i]! * a[ix (putE e j i) d]!
    b := b.push x
  return b

def bern (i : Nat) : Array Int :=
  let d := boxDeg i
  let a := densify (F.map (transform i)) d
  (List.range 4).foldl (fun a j => step a d j) a

def audit (i : Nat) : Bool := Fraw.all (fun a => fits a.1 baseDeg) && valid i && (bern i).all (fun n => n>=0)
#eval F.length
#eval [0,1,2].map (fun i => (audit i,(bern i).size,((bern i).toList.filter (· > 0)).length))
-- Expected: 68; [(true,1344,640),(true,1344,1330),(true,2800,1216)].
end ClusterTwoType
