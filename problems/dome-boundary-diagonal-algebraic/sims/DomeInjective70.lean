import Lean
import Std

/-! Independent finite checks for the two port choices of the 18-vertex
sphere, and exact endpoint-distance witnesses for analytic nonconstancy.
The real analytic and inverse-function arguments are in the manuscript. -/
namespace DomeInjective70

-- Formal a + b*sqrt(5). Evaluation at the real sqrt(5) preserves operations.
abbrev Q5 := Rat × Rat

def qr (a : Rat) : Q5 := (a,0)
def add (u v : Q5) : Q5 := (u.1+v.1,u.2+v.2)
def neg (u : Q5) : Q5 := (-u.1,-u.2)
def sub (u v : Q5) : Q5 := add u (neg v)
def mul (u v : Q5) : Q5 := (u.1*v.1+5*u.2*v.2,u.1*v.2+u.2*v.1)
def scale (a : Rat) (u : Q5) : Q5 := (a*u.1,a*u.2)
def ev (s : Rat) (u : Q5) : Rat := u.1+s*u.2

-- A difference whose evaluations at both rational bounds have the same
-- strict sign cannot vanish at real sqrt(5) in (2,9/4).
def separated (u v : Q5) : Bool :=
  let w := sub u v
  (decide (0 < ev 2 w) && decide (0 < ev (9/4) w)) ||
  (decide (ev 2 w < 0) && decide (ev (9/4) w < 0))

abbrev C := Q5 × Q5
-- Real horizontal coordinates are (sqrt(wx)*x,sqrt(wy)*y), with wy=wx*k.
def cmul (k : Rat) (u v : C) : C :=
  (sub (mul u.1 v.1) (scale k (mul u.2 v.2)),add (mul u.1 v.2) (mul u.2 v.1))
def conj (u : C) : C := (u.1,neg u.2)

def steps0 : List C :=
  let a := (qr (1/2),qr (1/2))
  let b := (qr (2/3),qr (2/3))
  [a,b,a,b,conj a,conj b,conj a,conj b]

def steps1 : List C :=
  let a := (qr (3/5),qr (4/5))
  let b := (qr (1/3),(0,4/15))
  let c := (qr (5/7),(0,4/7))
  [a,a,b,c,conj a,conj a,conj b,conj c]

def walk (k : Rat) (u : C) : List C → List C
  | [] => [u]
  | v::vs => u :: walk k (cmul k u v) vs

def horizontal0 := walk 2 (qr 1,qr 0) steps0
def horizontal1 := walk 1 (qr (1/4),qr 0) steps1

abbrev Point := Q5 × Q5 × Rat

def heights (a : Rat) : List Rat := [a+1/2,a,a+1/2,a+1,a+1/2,a,a+1/2,a+1]
def ringPts (h : List C) (a : Rat) : List Point :=
  (h.zip (heights a)).map (fun (u,z) => (u.1,u.2,z))
def up (p : Point) : Point := (p.1,p.2.1,p.2.2+1)
def pole : Point := (qr 0,qr 0,0)
def allPts (h : List C) (a : Rat) : List Point :=
  let ring := ringPts h a
  ring ++ ring.map up ++ [pole,up pole]
def sample0 := allPts horizontal0 (-1/2)
def sample1 := allPts horizontal1 (-1/4)

def dist (wx wy : Rat) (p q : Point) : Q5 :=
  let x := sub p.1 q.1
  let y := sub p.2.1 q.2.1
  let z := p.2.2-q.2.2
  add (add (scale wx (mul x x)) (scale wy (mul y y))) (qr (z*z))
def d0 (i j : Nat) := dist 1 2 (sample0[i]!) (sample0[j]!)
def d1 (i j : Nat) := dist 15 15 (sample1[i]!) (sample1[j]!)

abbrev Edge := Nat × Nat
abbrev Face := Nat × Nat × Nat

def bottom : List Face := [(16,0,1),(16,1,2),(16,2,3),(16,3,4),(16,4,5),(16,5,6),(16,6,7),(16,7,0)]
def top : List Face := [(17,8,9),(17,9,10),(17,10,11),(17,11,12),(17,12,13),(17,13,14),(17,14,15),(17,15,8)]
def band : List Face := [(0,1,9),(0,9,8),(1,2,9),(2,10,9),(2,3,10),(3,11,10),(3,4,12),(3,12,11),(4,5,13),(4,13,12),(5,6,13),(6,14,13),(6,7,14),(7,15,14),(7,0,8),(7,8,15)]
def faces := bottom ++ top ++ band

def canon (u v : Nat) : Edge := (min u v,max u v)
def fedges (f : Face) : List Edge := [canon f.1 f.2.1,canon f.2.1 f.2.2,canon f.2.2 f.1]
def allEdges := (faces.flatMap fedges).eraseDups

def inputFace : Face := (16,0,1)
def transFace : Face := (17,8,9)
def rotFace : Face := (17,9,10)
def annulus (out : Face) : List Face := faces.filter (fun f => f != inputFace && f != out)
def edgeBag (out : Face) := (annulus out).flatMap fedges
def bdry (out : Face) := (edgeBag out).eraseDups |>.filter (fun e => (edgeBag out).count e == 1)
def fv (f : Face) : List Nat := [f.1,f.2.1,f.2.2]

theorem samples_close : horizontal0[0]! = horizontal0[8]! ∧ horizontal1[0]! = horizontal1[8]! := by decide +kernel

theorem sample_unit_edges : ∀ e ∈ allEdges, d0 e.1 e.2=qr 1 ∧ d1 e.1 e.2=qr 1 := by decide +kernel

theorem sample1_injective : ∀ i j : Fin 18, i ≠ j → separated (d1 i.val j.val) (qr 0) = true := by decide +kernel

-- Every vertex outside a port moves relative to its own port at some sample.
def movingRelative (f : Face) (i : Nat) : Bool := (fv f).any (fun j => separated (d0 i j) (d1 i j))

theorem all_noninput_move : ∀ i : Fin 18, i.val ∉ fv inputFace → movingRelative inputFace i.val = true := by decide +kernel

theorem all_nonoutput_move : ∀ i : Fin 18, i.val ∉ fv transFace → movingRelative transFace i.val = true := by decide +kernel

theorem port_disjoint : (fv inputFace ++ fv transFace).Nodup ∧ (fv inputFace ++ fv rotFace).Nodup := by decide

theorem removed_faces_boundary : ∀ out ∈ [transFace,rotFace],
    (annulus out).length=30 ∧
    (∀ e ∈ allEdges, (edgeBag out).count e = if e ∈ fedges inputFace ++ fedges out then 1 else 2) := by decide

theorem actual_boundary : ∀ out ∈ [transFace,rotFace],
    ∀ e ∈ allEdges, e ∈ bdry out ↔ e ∈ fedges inputFace ++ fedges out := by decide

#print axioms samples_close
#print axioms sample_unit_edges
#print axioms sample1_injective
#print axioms all_noninput_move
#print axioms all_nonoutput_move
#print axioms port_disjoint
#print axioms removed_faces_boundary
#print axioms actual_boundary
end DomeInjective70
