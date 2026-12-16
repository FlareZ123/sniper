import Std

/-! Sparse polynomial identity replay for the nine-vertex GP5.1 disk bound.
    Monomials use four base-256 exponent digits. Every operand is checked
    to have digits <128, so pairwise monomial multiplication has no carry.
    The generated companion file supplies only linear-combination DAGs;
    the input geometric equations and target polynomials are built here. -/
namespace DomeNine25

abbrev Poly := List (Nat × Nat)
abbrev V3 := Poly × Poly × Poly
abbrev Vec := Int × Int × Int

def B : Nat := 256
def digit (e i : Nat) : Nat := (e / B^i) % B
def goodExp (e : Nat) : Bool :=
  e < B^4 && (List.range 4).all (fun i => digit e i < B/2)
def good (p : Nat) (f : Poly) : Bool :=
  f.all (fun (e,c) => goodExp e && c > 0 && c < p)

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
def pm (p : Nat) (f g : Poly) : Poly :=
  f.foldl (fun r (e,c) => pa p r (shift p e c g)) []
def sq (p : Nat) (f : Poly) : Poly := pm p f f

def vadd (p : Nat) (a b : V3) : V3 := (pa p a.1 b.1,pa p a.2.1 b.2.1,pa p a.2.2 b.2.2)
def vsub (p : Nat) (a b : V3) : V3 := (ps p a.1 b.1,ps p a.2.1 b.2.1,ps p a.2.2 b.2.2)
def vscale (p : Nat) (a : Poly) (b : V3) : V3 := (pm p a b.1,pm p a b.2.1,pm p a b.2.2)
def vdot (p : Nat) (a b : V3) : Poly :=
  pa p (pm p a.1 b.1) (scale p 3 (pa p (pm p a.2.1 b.2.1) (pm p a.2.2 b.2.2)))
def vc (p : Nat) (v : Vec) : V3 := (cst p v.1,cst p v.2.1,cst p v.2.2)
def outer : Array Vec := #[(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]
def mid : Array Vec := #[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
def us : Array Vec := #[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
def vs : Array Vec := #[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
def getV (a : Array Vec) (i : Nat) : Vec := a[i]?.getD (0,0,0)
def mi (p i : Nat) : V3 := if i<4 then vc p (getV mid i) else vc p (getV outer (i-4))
def di (p mask i : Nat) : Poly :=
  if i>=4 || (mask / 2^i)%2=1 then one else pa p one (sq p (x i))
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

def det (p : Nat) : Nat → List (List Poly) → Poly
  | 0, _ => one
  | _+1, [] => []
  | n+1, r::rs => r.zipIdx.foldl (fun acc (f,j) =>
       if f.isEmpty then acc else
       let a := pm p f (det p n (rs.map fun row => row.eraseIdx j))
       pa p acc (if j%2=0 then a else pn p a)) []
def lrow (p mask which i : Nat) : List Poly :=
  let o := vc p (getV outer which)
  let m := mi p i; let d := di p mask i; let n := ni p mask i
  let z := vadd p (vscale p d (vsub p m o)) n
  [scale p 2 z.1,scale p 6 z.2.1,scale p 6 z.2.2,
   pn p (pa p (pm p (pa p (ps p (vdot p m m) (vdot p o o)) (cst p 1200)) d)
            (scale p 2 (vdot p m n)))]
def cof (p : Nat) (rows : List (List Poly)) (k : Nat) : Poly :=
  let d := det p 3 (rows.map fun r => r.eraseIdx k)
  if k%2=0 then d else pn p d
def sphereMinor (p which : Nat) (rows : List (List Poly)) : Poly :=
  let h0 := cof p rows 0; let h1 := cof p rows 1; let h2 := cof p rows 2; let h3 := cof p rows 3
  let z := vsub p (h0,h1,h2) (vscale p h3 (vc p (getV outer which)))
  ps p (vdot p z z) (scale p 1600 (sq p h3))

-- kind 0 central; 1 Q fan; 2 R fan; 3 T fan.
def inputs (p mask kind which : Nat) : List Poly :=
  let a := which%4; let b := (which+1)%4; let c := (which+2)%4; let e := (which+3)%4
  let o := which+4
  let path := [unit p mask a b,unit p mask b c,unit p mask c e]
  let rows := [a,b,c,e].map (lrow p mask which)
  let fs := if kind=0 then [unit p mask 0 1,unit p mask 1 2,unit p mask 2 3,unit p mask 3 0,quad p mask 0 1 2 3]
    else if kind=1 then path ++ [unit p mask b e,quad p mask o a b e]
    else if kind=2 then path ++ [unit p mask a c,quad p mask o a c e]
    else path ++ [det p 4 rows] ++ (List.range 4).map (fun i => sphereMinor p which (rows.eraseIdx i))
  fs.filter (!·.isEmpty)
def goals (p mask kind which : Nat) : List Poly :=
  if p=7 && mask=0 && kind=3 && which=1 then
    [pa p (sq p (x 1)) one,ps p (x 0) (x 1),pa p (x 2) (cst p 3),pa p (x 3) (cst p 3)]
  else [one]

abbrev Step := List (Nat × Poly)
def stepOK (p : Nat) (vals : Array Poly) (s : Step) : Bool :=
  s.all fun (j,q) => j<vals.size && good p q && good p (vals[j]?.getD [])
def derive (p : Nat) (vals : Array Poly) (s : Step) : Poly :=
  s.foldl (fun acc (j,q) => pa p acc (pm p q (vals[j]?.getD []))) []
def replay (p : Nat) : Array Poly → List Step → Option (Array Poly)
  | vals, [] => some vals
  | vals, s::ss => if stepOK p vals s then
      let f := derive p vals s
      if good p f then replay p (vals.push f) ss else none
    else none

def check (p mask kind which : Nat) (steps : List Step) (targets : List Nat) : Bool :=
  let fs := inputs p mask kind which
  if fs.all (good p) then
    match replay p fs.toArray steps with
    | none => false
    | some vals => targets.length == (goals p mask kind which).length &&
        (targets.zip (goals p mask kind which)).all (fun (j,g) => vals[j]? == some g)
  else false

def identity (p : Nat) (terms : List (Poly × Poly)) (result : Poly) : Bool :=
  terms.all (fun (f,q) => good p f && good p q) && good p result &&
  terms.foldl (fun r (f,q) => pa p r (pm p f q)) [] == result

end DomeNine25

namespace DomeNine25

abbrev G := Int × Int
abbrev GV := G × G × G
def ga (a b : G) : G := (a.1+b.1,a.2+b.2)
def gn (a : G) : G := (-a.1,-a.2)
def gs (a b : G) : G := ga a (gn b)
def gm (a b : G) : G := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def gc (a : Int) : G := (a,0)
def gpow (a : G) : Nat → G
  | 0 => (1,0)
  | n+1 => gm a (gpow a n)
def gred (p : Int) (a : G) : G := (a.1%p,a.2%p)
def gv (v : Vec) : GV := (gc v.1,gc v.2.1,gc v.2.2)
def gva (a b : GV) : GV := (ga a.1 b.1,ga a.2.1 b.2.1,ga a.2.2 b.2.2)
def gvs (a b : GV) : GV := (gs a.1 b.1,gs a.2.1 b.2.1,gs a.2.2 b.2.2)
def gvsm (s : G) (a : GV) : GV := (gm s a.1,gm s a.2.1,gm s a.2.2)
def gdot (a b : GV) : G := ga (gm a.1 b.1) (gm (gc 3) (ga (gm a.2.1 b.2.1) (gm a.2.2 b.2.2)))
def gts : Array G := #[(0,1),(0,1),(-3,0),(-3,0)]
def gt (i : Nat) : G := gts[i]?.getD (0,0)
def gd (i : Nat) : G := ga (gc 1) (gm (gt i) (gt i))
def gN (i : Nat) : GV := gva (gvsm (gs (gc 1) (gm (gt i) (gt i))) (gv (getV us i)))
                           (gvsm (gm (gc 2) (gt i)) (gv (getV vs i)))
def gM (i : Nat) : GV := gv (getV mid i)
def gO : GV := gv (getV outer 1)
def T3 : GV := ((0,0),(-4,-8),(-2,16))
def exactSphere : G := let z := gvs T3 (gvsm (gc 3) gO); gs (gdot z z) (gc (9*1600))
def exactRow (i : Nat) : G :=
  let z := gva (gvsm (gd i) (gvs (gM i) gO)) (gN i)
  gs (gm (gc 2) (gdot T3 z))
     (gm (gc 3) (ga (gm (ga (gs (gdot (gM i) (gM i)) (gdot gO gO)) (gc 1200)) (gd i))
                   (gm (gc 2) (gdot (gM i) (gN i)))))
def exactEdge (i j : Nat) : G :=
  let dm := gvs (gM i) (gM j)
  gs (gs (ga (gm (ga (gdot dm dm) (gc 800)) (gm (gd i) (gd j)))
              (gm (gc 2) (gm (gdot dm (gN i)) (gd j))))
         (gm (gc 2) (gm (gdot dm (gN j)) (gd i))))
      (gm (gc 2) (gdot (gN i) (gN j)))

theorem exact_pole_solution : exactSphere = (0,0) ∧
  (List.range 4).map exactRow = [(0,0),(0,0),(0,0),(0,0)] ∧
  exactEdge 1 2 = (0,0) ∧ exactEdge 2 3 = (0,0) ∧ exactEdge 3 0 = (0,0) := by decide

-- Differentiate the literal reduced geometric polynomials and evaluate at i,i,-3,-3.
def deriv (p i : Nat) (f : Poly) : Poly :=
  f.filterMap fun (e,c) =>
    let d := digit e i; let k := (c*d)%p
    if k=0 then none else some (e-B^i,k)
def geval (p : Nat) (f : Poly) : G :=
  f.foldl (fun r (e,c) =>
    let v := (List.range 4).foldl (fun a i => gm a (gpow (gt i) (digit e i))) (gc (c:Int))
    gred (p:Int) (ga r v)) (0,0)
def gdet : Nat → List (List G) → G
  | 0, _ => (1,0)
  | _+1, [] => (0,0)
  | n+1,r::rs => r.zipIdx.foldl (fun acc (v,j) =>
     let a := gm v (gdet n (rs.map fun row => row.eraseIdx j))
     ga acc (if j%2=0 then a else gn a)) (0,0)
def jac : List (List G) :=
  ((inputs 7 0 3 1).take 4).map (fun f => (List.range 4).map (fun i => geval 7 (deriv 7 i f)))
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem full_rank_pole : gred 7 (gdet 4 jac) = (5,4) := by decide
#print axioms exact_pole_solution
#print axioms full_rank_pole
end DomeNine25
