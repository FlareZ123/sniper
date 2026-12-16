import Std
namespace StarVandermonde63
open Lean.Grind
variable {R : Type} [CommRing R]

def d (u v : R) := u*v*(v-u)

theorem triple_det (a b c z : R)
    (h1 : (z-a)*(z-b)=0) (h2 : (z-a)*(z-c)=0)
    (h3 : (z-b)*(z-c)=0) :
    (b-a)*(c-a)*(c-b)=0 := by
  have h4 : (b-a)*(z-c)=0 := by grind
  have h5 : (c-b)*(z-a)=0 := by grind
  grind

theorem triple_rewrite (a b c : R) :
    (b-a)*(c-a)*(c-b)=d a b-d a c+d b c := by unfold d; grind

theorem linear_syzygy (u v w : R) :
    w*d u v+u*d v w-v*d u w=0 := by unfold d; grind

theorem c10_annihilation (a b c e : R) (q : R)
    (h12 : d a b=0) (h14 : d a e=0) (h34 : d c e=0)
    (h13 : d a c=q) (h23 : d b c=q) (h24 : d b e=q) :
    a*q=0 ∧ b*q=0 ∧ c*q=0 ∧ e*q=0 := by
  have h1 := linear_syzygy a c e
  have h2 := linear_syzygy a b e
  have h3 := linear_syzygy a b c
  have h4 := linear_syzygy b c e
  grind

-- These identities show that the full relative maximal ideal kills epsilon,
-- not merely its terminal variables.
theorem root_center (u v z : R)
    (h1 : z*(z-u)=0) (h2 : z*(z-v)=0) (h3 : (z-u)*(z-v)=0) :
    z*u=u*v ∧ z*v=u*v := by grind

theorem center_defect (u v w z q : R)
    (h : (z-u)*(z-w)=0) (h' : (z-v)*(z-w)=0)
    (hq : d u v=q) (hw : w*q=0) : z*q=0 := by
  unfold d at hq
  grind

-- The two duplicate star generators are killed by both differences.
theorem twin_forward (u v y1 y2 w : R)
    (h1 : u*y1=0) (h2 : u*y2=0) (h3 : u*w=0)
    (h4 : v*y1+v*(v-u)=0) (h5 : v*y2+v*(v-u)=0)
    (h6 : v*w+v*(v-u)*y1=0) :
    u*(y2-y1)=0 ∧ v*(y2-y1)=0 ∧ u*(w+v*y1)=0 ∧ v*(w+v*y1)=0 := by grind

theorem twin_backward (u v y dd ww : R)
    (h1 : u*y=0) (h2 : v*y+v*(v-u)=0)
    (h3 : u*dd=0) (h4 : v*dd=0) (h5 : u*ww=0) (h6 : v*ww=0) :
    u*(y+dd)=0 ∧ v*(y+dd)+v*(v-u)=0 ∧
    u*(ww-v*y)=0 ∧ v*(ww-v*y)+v*(v-u)*y=0 ∧
    v*(ww-v*y)+v*(v-u)*(y+dd)=0 := by grind

-- An integral cubic functional on the translation-invariant pentagonal star algebra.
def val : Nat → Nat → Nat → Int
  | 0, 0, 5 => 2
  | 0, 1, 5 => 2
  | 0, 2, 2 => 1
  | 0, 2, 5 => 2
  | 0, 4, 5 => 2
  | 0, 5, 5 => 4
  | 1, 1, 5 => 2
  | 1, 1, 6 => 1
  | 1, 2, 2 => 1
  | 1, 2, 5 => 2
  | 1, 2, 6 => 1
  | 1, 3, 3 => 1
  | 1, 3, 6 => 1
  | 1, 4, 5 => 2
  | 1, 5, 5 => 4
  | 1, 5, 6 => 1
  | 1, 6, 6 => 2
  | 2, 2, 5 => 3
  | 2, 2, 6 => 1
  | 2, 4, 5 => 2
  | 2, 5, 5 => 4
  | 2, 5, 6 => 1
  | 2, 6, 6 => 1
  | 3, 3, 6 => 1
  | 3, 5, 6 => -1
  | 3, 6, 6 => 1
  | 4, 4, 5 => 2
  | 4, 5, 5 => 4
  | 5, 5, 5 => 6
  | 5, 5, 6 => 1
  | 6, 6, 6 => 2
  | _, _, _ => 0

def eval (i j k : Option Nat) : Int :=
  match i,j,k with
  | some a,some b,some c =>
    let x := min a (min b c)
    let z := max a (max b c)
    val x (a+b+c-x-z) z
  | _,_,_ => 0

def terminal (i : Nat) : Option Nat := if i%5=0 then none else some (i%5-1)
def center (i : Nat) : Option Nat := some (i+4)

def row (i j k q : Nat) : Int :=
  let z := center i
  let a := terminal (i+j)
  let b := terminal (i+k)
  eval z z (some q)-eval z a (some q)-eval z b (some q)+eval a b (some q)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_rows : ∀ i : Fin 5, ∀ j k : Fin 3, ∀ q : Fin 9,
    j.val < k.val → row i.val j.val k.val q.val=0 := by decide

theorem pure_cubes : ∀ i : Fin 4, eval (some i.val) (some i.val) (some i.val)=0 := by decide

theorem defect_unit : eval (some 0) (some 2) (some 2)-eval (some 0) (some 0) (some 2)=1 := by decide

#print axioms triple_det
#print axioms triple_rewrite
#print axioms linear_syzygy
#print axioms c10_annihilation
#print axioms root_center
#print axioms center_defect
#print axioms twin_forward
#print axioms twin_backward
#print axioms all_rows
#print axioms pure_cubes
#print axioms defect_unit
end StarVandermonde63
