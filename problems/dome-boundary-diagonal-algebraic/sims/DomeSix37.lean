import Std

/-! Independent sparse polynomial replay and literal geometry for the I=6
nonadjacent-extra branch. Monomials packed in four base-256 digits. The
operations follow the existing DomeNine25 replay convention. -/
namespace DomeSix37
abbrev Poly := List (Nat × Nat)
abbrev V3 := Poly × Poly × Poly
abbrev Vec := Int × Int × Int

def B : Nat := 256
def digit (e i : Nat) : Nat := (e / B^i) % B
def goodExp (e : Nat) : Bool := e < B^4 && (List.range 4).all (fun i => digit e i < B/2)
def good (p : Nat) (f : Poly) : Bool := f.all (fun (e,c) => goodExp e && c > 0 && c < p)
def cst (p : Nat) (c : Int) : Poly :=
  let r := (c % (p:Int)).toNat
  if r=0 then [] else [(0,r)]
def x (i : Nat) : Poly := [(B^i,1)]
def one : Poly := [(0,1)]
def addAux (p : Nat) : Nat → Poly → Poly → Poly
  | 0, _, _ => []
  | _+1, [], g => g
  | _+1, f, [] => f
  | n+1, (e,a)::f, (d,b)::g =>
    if e<d then (e,a)::addAux p n f ((d,b)::g)
    else if d<e then (d,b)::addAux p n ((e,a)::f) g
    else let v := (a+b)%p
         if v=0 then addAux p n f g else (e,v)::addAux p n f g
def pa (p : Nat) (f g : Poly) : Poly := addAux p (f.length+g.length+1) f g
def scale (p : Nat) (c : Nat) (f : Poly) : Poly :=
  if c%p=0 then [] else f.filterMap fun (e,a) =>
    let v := (a*c)%p
    if v=0 then none else some (e,v)
def pn (p : Nat) (f : Poly) : Poly := scale p (p-1) f
def ps (p : Nat) (f g : Poly) : Poly := pa p f (pn p g)
def shift (p e c : Nat) (f : Poly) : Poly := (scale p c f).map fun (d,a) => (d+e,a)
def pm (p : Nat) (f g : Poly) : Poly := f.foldl (fun r (e,c) => pa p r (shift p e c g)) []
def sq (p : Nat) (f : Poly) : Poly := pm p f f
def vadd (p : Nat) (a b : V3) : V3 := (pa p a.1 b.1,pa p a.2.1 b.2.1,pa p a.2.2 b.2.2)
def vsub (p : Nat) (a b : V3) : V3 := (ps p a.1 b.1,ps p a.2.1 b.2.1,ps p a.2.2 b.2.2)
def vscale (p : Nat) (a : Poly) (b : V3) : V3 := (pm p a b.1,pm p a b.2.1,pm p a b.2.2)
def vdot (p : Nat) (a b : V3) : Poly := pa p (pm p a.1 b.1) (scale p 3 (pa p (pm p a.2.1 b.2.1) (pm p a.2.2 b.2.2)))
def vc (p : Nat) (v : Vec) : V3 := (cst p v.1,cst p v.2.1,cst p v.2.2)
def outer : Array Vec := #[(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]
def mid : Array Vec := #[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
def us : Array Vec := #[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
def vs : Array Vec := #[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
def getV (a : Array Vec) (i : Nat) : Vec := a[i]?.getD (0,0,0)
def mi (p i : Nat) : V3 := if i<4 then vc p (getV mid i) else vc p (getV outer (i-4))
def di (p mask i : Nat) : Poly := if i>=4 || (mask / 2^i)%2=1 then one else pa p one (sq p (x i))
def ni (p mask i : Nat) : V3 :=
  if i>=4 then vc p (0,0,0)
  else if (mask / 2^i)%2=1 then vscale p (cst p (-1)) (vc p (getV us i))
  else vadd p (vscale p (ps p one (sq p (x i))) (vc p (getV us i)))
              (vscale p (scale p 2 (x i)) (vc p (getV vs i)))
def radius (i : Nat) : Int := if i<4 then 1200 else 0
def dist (p mask i j : Nat) : Poly :=
  if i=j then [] else
  let dm := vsub p (mi p i) (mi p j)
  let d := di p mask i; let e := di p mask j
  let n := ni p mask i; let m := ni p mask j
  ps p (ps p (pa p (pm p (pa p (vdot p dm dm) (cst p (radius i+radius j))) (pm p d e))
                  (scale p 2 (pm p (vdot p dm n) e)))
             (scale p 2 (pm p (vdot p dm m) d)))
       (scale p 2 (vdot p n m))
def unit (p mask i j : Nat) : Poly := ps p (dist p mask i j) (scale p 1600 (pm p (di p mask i) (di p mask j)))
def quad (p mask i j k l : Nat) : Poly :=
  let d := pm p (di p mask i) (di p mask k)
  let e := pm p (di p mask j) (di p mask l)
  ps p (pm p (ps p (scale p 6400 d) (dist p mask i k))
             (ps p (scale p 6400 e) (dist p mask j l)))
       (scale p (4*1600^2) (pm p d e))
def inputs (p mask kind : Nat) : List Poly :=
  let fs := if kind=0 then [unit p mask 0 2,unit p mask 1 2,unit p mask 2 3,quad p mask 4 3 2 0,quad p mask 5 0 2 1]
    else if kind=1 then [unit p mask 0 1,unit p mask 1 3,unit p mask 2 3,quad p mask 4 0 1 3,quad p mask 6 1 3 2]
    else [unit p mask 1 2,unit p mask 2 0,unit p mask 3 0,quad p mask 5 1 2 0,quad p mask 7 2 0 3]
  fs.filter (!·.isEmpty)
def identity (p : Nat) (terms : List (Poly × Poly)) (result : Poly) : Bool :=
  terms.all (fun (f,q) => good p f && good p q) && good p result &&
  terms.foldl (fun r (f,q) => pa p r (pm p f q)) [] == result

-- Coordinate data are independently checked in the scaled metric.
def qI (v : Vec) : Int := v.1*v.1+3*v.2.1*v.2.1+3*v.2.2*v.2.2
def dotI (a b : Vec) : Int := a.1*b.1+3*a.2.1*b.2.1+3*a.2.2*b.2.2
def subI (a b : Vec) : Vec := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)
def addI (a b : Vec) : Vec := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def mulI (c : Int) (a : Vec) : Vec := (c*a.1,c*a.2.1,c*a.2.2)
def circleOK (i : Nat) : Bool :=
  let a := getV outer i; let b := getV outer ((i+1)%4)
  let m := getV mid i; let u := getV us i; let v := getV vs i
  qI (subI a b)==1600 && mulI 2 m==addI a b &&
  qI u==1200 && qI v==1200 && dotI u v==0 &&
  dotI (subI a b) u==0 && dotI (subI a b) v==0

theorem literal_circles : (List.range 4).all circleOK = true := by decide
#print axioms literal_circles
end DomeSix37
