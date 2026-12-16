import Std

/-! Literal GF(8) pointed-oval Tits quadrangle. Vertices 0..511 are
    affine points x+8*y+64*z; 512..583 are projected plane points
    (direction, offset); 584 is the translation point. -/
namespace TitsOval8

def add (a b : Nat) : Nat := a ^^^ b
-- GF(2)[X]/(X^3+X+1), with multiplication by X reduced modulo 0b1011.
def xt (a : Nat) : Nat := if a < 4 then 2*a else (2*a) ^^^ 11
def mul (a b : Nat) : Nat :=
  add (if b % 2 = 1 then a else 0)
    (add (if b / 2 % 2 = 1 then xt a else 0)
         (if b / 4 % 2 = 1 then xt (xt a) else 0))
def inv (a : Nat) : Nat := ([0,1,5,6,7,2,3,4] : List Nat)[a]!
def f (x y : Nat) : Nat := if y = 0 then 0 else mul (mul x x) (inv y)

def vx (v : Nat) : Nat := v % 8
def vy (v : Nat) : Nat := v / 8 % 8
def vz (v : Nat) : Nat := v / 64
def dir (v : Nat) : Nat := (v-512) / 8
def off (v : Nat) : Nat := (v-512) % 8
def inPlane (v p : Nat) : Bool :=
  if dir p = 8 then vy v == off p
  else add (vx v) (mul (dir p) (vy v)) == off p

def adj (a b : Nat) : Bool :=
  if a = b then false else
  if a = 584 then (512 <= b && b < 584) else
  if b = 584 then (512 <= a && a < 584) else
  if a < 512 then
    if b < 512 then
      let dx := add (vx a) (vx b)
      let dy := add (vy a) (vy b)
      (dx != 0 || dy != 0) && add (vz a) (vz b) == f dx dy
    else inPlane a b
  else if b < 512 then inPlane b a else dir a == dir b

def survivors : List Nat := (List.range 585).filter (fun v => v != 0 && !adj 0 v)
def nb (a : Nat) : List Nat := survivors.filter (adj a)
-- For distinct nonadjacent centers a,b, the distance-three candidates on
-- a's side are the neighbors v with neither adjacency to b nor a common
-- surviving neighbor with b. In the actual GQ deletion all distances <=3.
def far (a b : Nat) : List Nat :=
  let bs := nb b
  (nb a).filter (fun v => v != b && !adj v b && !bs.any (adj v))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem inverse_check : ((List.range 7).all (fun i => mul (i+1) (inv (i+1)) == 1)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem oval_slopes_check : ((List.range 64).all fun a => (List.range 64).all fun b =>
  let ax := a % 8; let ay := a / 8
  let bx := b % 8; let byy := b / 8
  if add (mul ax byy) (mul ay bx) = 0 then true
  else add (f ax ay) (f bx byy) != f (add ax bx) (add ay byy)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_centers : survivors.contains 72 = true ∧ survivors.contains 584 = true ∧ adj 72 584 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_counts : survivors.length = 512 ∧ (nb 72).length = 63 ∧ (nb 584).length = 63 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_common : ((nb 72).filter (adj 584)).length = 8 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_far : far 72 584 = [64] ∧ far 584 72 = [] := by decide

-- Explicit length-three path from the exceptional neighbor 64 to 584.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_path : survivors.contains 577 = true ∧ adj 64 72 = true ∧ adj 72 577 = true ∧ adj 577 584 = true := by decide

#print axioms inverse_check
#print axioms oval_slopes_check
#print axioms literal_centers
#print axioms literal_counts
#print axioms literal_common
#print axioms literal_far
#print axioms literal_path
end TitsOval8
