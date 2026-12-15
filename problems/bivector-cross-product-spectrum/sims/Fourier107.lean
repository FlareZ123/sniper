import Std

/-! Fourier-block certificate for the dimension-ten BVCP obstruction.
Cyclotomic integer coefficients (r,s) denote r+s*w with w^2=-1-w.
The rank argument over complex specializations is documented separately. -/
namespace Fourier107
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Int × Int
abbrev Mon := Nat × Nat × Nat × Nat
abbrev Poly := List (Mon × C)
abbrev Row := List (Nat × Poly)
abbrev Step := Nat × Nat × Nat

def cz : C := (0,0)
def co : C := (1,0)
def ca (x y : C) : C := (x.1+y.1,x.2+y.2)
def cm (x y : C) : C := (x.1*y.1-x.2*y.2,x.1*y.2+x.2*y.1-x.2*y.2)
def cs (a : Int) (x : C) : C := (a*x.1,a*x.2)
def wp (i : Nat) : C := if i%3 == 0 then (1,0) else if i%3 == 1 then (0,1) else (-1,-1)
def zmon : Mon := (0,0,0,0)
def unit (i : Nat) : Mon := (if i == 0 then 1 else 0, if i == 1 then 1 else 0,
  if i == 2 then 1 else 0, if i == 3 then 1 else 0)
def madd (a b : Mon) : Mon := (a.1+b.1,a.2.1+b.2.1,a.2.2.1+b.2.2.1,a.2.2.2+b.2.2.2)
def mmin (a b : Mon) : Mon := (min a.1 b.1,min a.2.1 b.2.1,min a.2.2.1 b.2.2.1,min a.2.2.2 b.2.2.2)
def msub (a b : Mon) : Mon := (a.1-b.1,a.2.1-b.2.1,a.2.2.1-b.2.2.1,a.2.2.2-b.2.2.2)
def ins (m : Mon) (c : C) : Poly → Poly
  | [] => if c == cz then [] else [(m,c)]
  | (n,d)::ps => if m == n then
      if ca c d == cz then ps else (n,ca c d)::ps
    else (n,d)::ins m c ps

def add (p q : Poly) : Poly := q.foldl (fun r t => ins t.1 t.2 r) p
def scl (c : C) (p : Poly) : Poly := if c == cz then [] else p.map (fun t => (t.1,cm c t.2))
def mul (p q : Poly) : Poly := p.foldl (fun r t => q.foldl (fun s u => ins (madd t.1 u.1) (cm t.2 u.2) s) r) []
def eqp (p q : Poly) : Bool := (add p (scl (-1,0) q)).isEmpty

def get (r : Row) (i : Nat) : Poly := match r.find? (fun t => t.1 == i) with
  | none => [] | some t => t.2

def rinc (i : Nat) (p : Poly) : Row → Row
  | [] => if p.isEmpty then [] else [(i,p)]
  | (j,q)::rs => if i == j then
      let a := add q p
      if a.isEmpty then rs else (j,a)::rs
    else (j,q)::rinc i p rs

def radd (a b : Row) : Row := b.foldl (fun r t => rinc t.1 t.2 r) a
def rscale (p : Poly) (r : Row) : Row := r.foldl (fun s t => rinc t.1 (mul p t.2) s) []
def norm (r : Row) : Row :=
  let ts := r.flatMap Prod.snd
  match ts with
  | [] => []
  | t::rest =>
    let shift := rest.foldl (fun m u => mmin m u.1) t.1
    let cg (m : Nat) (u : Mon × C) := Nat.gcd (Nat.gcd m u.2.1.natAbs) u.2.2.natAbs
    let g := ts.foldl cg 0
    r.map (fun v => (v.1,v.2.map (fun w => (msub w.1 shift,(w.2.1 / Int.ofNat g,w.2.2 / Int.ofNat g)))))

def groups : List (List (List Nat)) := [
  [[0,1,2],[3,4,5],[6,7,8]], [[0,3,6],[1,4,7],[2,5,8]],
  [[0,4,8],[1,5,6],[2,3,7]], [[0,5,7],[1,3,8],[2,4,6]]]

def mask (xs : List Nat) : Nat := xs.foldl (fun m x => m+2^x) 0
def decode (m : Nat) : List Nat := (List.range 9).filter (fun x => m.testBit x)
def orient : List Nat → Int
  | [] => 1
  | x::xs => if xs.contains x then 0 else
      (if (xs.filter (fun y => y < x)).length % 2 == 0 then 1 else -1)*orient xs

def trans (t x : Nat) : Nat := ((x/3+t/3)%3)*3+(x%3+t%3)%3
def lex : List Nat → List Nat → Bool
  | [], [] => false | [], _ => true | _, [] => false
  | x::xs,y::ys => if x==y then lex xs ys else x<y

def rep (xs : List Nat) : List Nat := (List.range 9).foldl (fun best t =>
  let tr := decode (mask (xs.map (trans t)))
  if lex tr best then tr else best) (decode (mask xs))
def orbit (u v : Nat) (xs : List Nat) : Nat × C :=
  let q := rep xs
  let t := (List.range 9).find? (fun t => mask (q.map (trans t)) == mask xs) |>.getD 9
  (mask q,cs (orient (q.map (trans t))) (wp (u*(t/3)+v*(t%3))))
def allowed (n : Nat) (xs : List Nat) : Bool := n != 2 || (groups.take 2).flatten.all (fun l => let t := (xs.filter l.contains).length; t>0 && t<3)

def coeff (d : Nat) (sg s : Int) : Poly := if sg == 0 then [(unit d,(s,0))] else [(zmon,(s*(if d == 1 then sg else 1),0))]
def drow (n : Nat) (sg : Int) (u v i j k : Nat) : Row := (List.range n).foldl (fun r d =>
  let l := ((groups[d]!).find? (fun l => l.contains i)).getD []
  match l.filter (fun p => p != i) with
  | [p,q] =>
    let xs := [j,k,p,q]
    let s := orient xs * orient [i,p,q]
    if s == 0 || !allowed n xs then r else
      let (m,c) := orbit u v xs
      rinc m (scl c (coeff d sg s)) r
  | _ => r) []
def raw (n : Nat) (sg : Int) (u v j k : Nat) : Row := norm (radd (drow n sg u v 0 j k) (drow n sg u v j 0 k))

def eliminate (row : Row) (prior : Nat × Row) : Row :=
  let c := get row prior.1
  if c.isEmpty then row else
    norm (radd (rscale (get prior.2 prior.1) row) (rscale (scl (-1,0) c) prior.2))
def reduceRow (ps : List (Nat × Row)) (r : Row) : Row := ps.foldl eliminate r

def build (n : Nat) (sg : Int) (u v : Nat) (steps : List Step) : Option (List (Nat × Row)) :=
  steps.foldlM (fun ps (j,k,col) => do
    let r := reduceRow ps (raw n sg u v j k)
    if (get r col).length == 1 && !(ps.any (fun p => p.1 == col)) && ps.all (fun p => (get r p.1).isEmpty) then
      some (ps ++ [(col,r)]) else none) []
def allQuads : List (List Nat) := (List.range 512).filterMap (fun m => let q := decode m; if q.length==4 then some q else none)
def colset (n : Nat) : List Nat := ((allQuads.filter (allowed n)).filter (fun q => q == rep q)).map mask

def checkRank (n : Nat) (sg : Int) (u v : Nat) (steps : List Step) (expected : Nat) : Bool :=
  match build n sg u v steps with
  | none => false
  | some ps =>
    ps.length + expected == (if n == 2 then 5 else 14)

-- A residual singleton with prescribed polynomial coefficient.
def checkResid (n : Nat) (sg : Int) (u v : Nat) (steps : List Step) (j k col : Nat) (p : Poly) : Bool :=
  match build n sg u v steps with
  | none => false
  | some ps => match reduceRow ps (raw n sg u v j k) with
    | [(c,q)] => c == col && !(ps.any (fun x => x.1 == c)) && (eqp p q || eqp p (scl (-1,0) q))
    | _ => false

def s4_z_00 : List Step := [(0,1,163),(0,2,99),(0,5,275),(0,3,267),(0,4,15),(3,4,291),(0,6,147),(0,7,75),(0,8,71),(1,3,83),(3,1,51),(1,4,139),(4,2,43)]
theorem audit01 : checkRank 4 (0) 0 0 s4_z_00 1 = true := by decide

def s4_z_01 : List Step := [(1,2,291),(0,1,163),(0,2,99),(0,5,275),(5,7,83),(0,3,267),(0,4,15),(0,6,147),(0,7,75),(0,8,71),(3,7,51),(4,1,139),(4,3,43),(1,4,27)]
theorem audit02 : checkRank 4 (0) 0 1 s4_z_01 0 = true := by decide

def s4_z_10 : List Step := [(3,6,291),(0,1,163),(0,2,99),(0,5,275),(5,7,83),(0,3,267),(0,4,15),(0,6,147),(0,7,75),(0,8,71),(3,7,51),(3,8,43),(1,4,139),(1,3,27)]
theorem audit03 : checkRank 4 (0) 1 0 s4_z_10 0 = true := by decide

def s4_z_11 : List Step := [(1,2,291),(0,1,163),(0,2,99),(0,5,275),(0,3,267),(0,4,15),(0,6,147),(0,7,75),(0,8,71),(1,5,83),(1,8,139),(3,1,51),(3,2,43),(4,2,27)]
theorem audit04 : checkRank 4 (0) 1 1 s4_z_11 0 = true := by decide

def s4_z_12 : List Step := [(1,2,291),(0,1,163),(0,2,99),(0,5,275),(5,7,83),(0,3,267),(0,4,15),(0,6,147),(0,7,75),(0,8,71),(3,7,51),(3,8,43),(4,1,139),(1,4,27)]
theorem audit05 : checkRank 4 (0) 1 2 s4_z_12 0 = true := by decide

def s3_z_00 : List Step := [(1,4,291),(0,2,99),(0,1,275),(0,3,147),(3,2,139),(0,4,75),(0,5,15),(0,6,71),(1,3,163),(1,5,83),(3,1,51),(4,2,267)]
theorem audit06 : checkRank 3 (0) 0 0 s3_z_00 2 = true := by decide
theorem audit07 : checkResid 3 (0) 0 0 s3_z_00 1 7 27 [((0,0,2,0),(-1,0)),((0,2,0,0),(1,0))] = true := by decide

def s3_z_01 : List Step := [(1,2,291),(0,2,99),(0,1,275),(0,3,147),(3,2,139),(0,4,75),(0,5,15),(0,6,71),(1,3,163),(1,5,83),(3,1,51),(5,3,267),(4,2,27)]
theorem audit08 : checkRank 3 (0) 0 1 s3_z_01 1 = true := by decide
theorem audit09 : checkResid 3 (0) 0 1 s3_z_01 1 4 43 [((0,2,0,0),(-1,-1)),((0,0,2,0),(1,0))] = true := by decide

def s3_z_10 : List Step := [(1,4,291),(0,2,99),(0,1,275),(0,3,147),(3,2,139),(3,4,43),(0,4,75),(0,5,15),(0,6,71),(1,3,163),(1,5,83),(3,1,51),(5,3,267),(4,2,27)]
theorem audit10 : checkRank 3 (0) 1 0 s3_z_10 0 = true := by decide

def s3_z_11 : List Step := [(1,2,291),(0,2,99),(0,1,275),(0,3,147),(3,2,139),(3,4,43),(0,4,75),(0,5,15),(0,6,71),(1,3,163),(1,5,83),(3,1,51),(4,2,267)]
theorem audit11 : checkRank 3 (0) 1 1 s3_z_11 1 = true := by decide
theorem audit12 : checkResid 3 (0) 1 1 s3_z_11 1 7 27 [((0,0,2,0),(-1,0)),((0,2,0,0),(1,0))] = true := by decide

def s3_z_12 : List Step := [(1,2,291),(0,2,99),(0,1,275),(0,3,147),(3,2,139),(3,4,43),(0,4,75),(0,5,15),(0,6,71),(1,3,163),(1,5,83),(3,1,51),(5,3,267),(4,2,27)]
theorem audit13 : checkRank 3 (0) 1 2 s3_z_12 0 = true := by decide

def s2_p_00 : List Step := [(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit14 : checkRank 2 (1) 0 0 s2_p_00 1 = true := by decide

def s2_p_01 : List Step := [(1,2,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit15 : checkRank 2 (1) 0 1 s2_p_01 0 = true := by decide

def s2_p_10 : List Step := [(3,6,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit16 : checkRank 2 (1) 1 0 s2_p_10 0 = true := by decide

def s2_p_11 : List Step := [(1,2,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit17 : checkRank 2 (1) 1 1 s2_p_11 0 = true := by decide

def s2_p_12 : List Step := [(1,2,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit18 : checkRank 2 (1) 1 2 s2_p_12 0 = true := by decide

def s2_m_00 : List Step := [(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit19 : checkRank 2 (-1) 0 0 s2_m_00 1 = true := by decide

def s2_m_01 : List Step := [(1,2,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit20 : checkRank 2 (-1) 0 1 s2_m_01 0 = true := by decide

def s2_m_10 : List Step := [(3,6,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit21 : checkRank 2 (-1) 1 0 s2_m_10 0 = true := by decide

def s2_m_11 : List Step := [(1,2,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit22 : checkRank 2 (-1) 1 1 s2_m_11 0 = true := by decide

def s2_m_12 : List Step := [(1,2,291),(4,5,163),(1,8,99),(3,8,275),(1,5,267)]
theorem audit23 : checkRank 2 (-1) 1 2 s2_m_12 0 = true := by decide

theorem supportCount : (allQuads.filter (allowed 2)).length = 45 := by decide
end Fourier107
