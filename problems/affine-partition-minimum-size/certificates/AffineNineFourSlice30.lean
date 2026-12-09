import Std

namespace AffineNineFourSlice30
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Literal F_9 = F_3[i], i^2 = -1, with a+b*i encoded as a+3*b.
def add (a b : Nat) : Nat := ((a%3+b%3)%3)+3*((a/3+b/3)%3)
def sub (a b : Nat) : Nat := ((a%3+3-b%3)%3)+3*((a/3+3-b/3)%3)
def mul (a b : Nat) : Nat := ((a%3*(b%3)+2*(a/3)*(b/3))%3)+3*((a%3*(b/3)+(a/3)*(b%3))%3)
def addP (a b : Nat) : Nat := add (a%9) (b%9) + 9*add (a/9) (b/9)
def scaleP (t p : Nat) : Nat := mul t (p%9) + 9*mul t (p/9)
abbrev Trajectory := Nat × Nat
def pos (t : Nat) (z : Trajectory) : Nat := addP (scaleP (sub 1 t) z.1) (scaleP t z.2)
def label (d p : Nat) : Nat := if d=9 then p/9 else sub (p%9) (mul d (p/9))
def occupied (t : Nat) (T : List Trajectory) : List Nat := T.map (pos t)
def rowsUsed (t d : Nat) (T : List Trajectory) : Nat := ((occupied t T).map (label d)).eraseDups.length

def counts (F : List Nat) (d : Nat) : List Nat := (List.range 9).map fun b => (F.filter fun p => label d p == b).length

def complement57 (F : List Nat) : Prop :=
  F.Nodup ∧ F.length=24 ∧ (∀ p ∈ F, p<81) ∧
  ((List.range 10).filter (fun d => (counts F d).all (fun n => n==0 || n==6))).length=1 ∧
  ((List.range 10).filter (fun d => (counts F d).all (fun n => n==0 || n==3))).length=9

def fourSlicePacking (F G : List Nat) (T : List Trajectory) : Prop :=
  (∀ z ∈ T, z.1 ∈ F ∧ z.2 ∈ G) ∧
  (occupied 0 T).Nodup ∧ (occupied 1 T).Nodup ∧
  (occupied 2 T).Nodup ∧ (occupied 3 T).Nodup ∧
  ((List.range 10).any fun d => rowsUsed 2 d T <= 3) = true ∧
  ((List.range 10).any fun d => rowsUsed 3 d T <= 3) = true

def F0 : List Nat := [0,1,2,3,4,5,10,11,12,14,15,16,27,29,31,32,33,34,36,37,39,40,42,43]
def F1 : List Nat := [0,1,4,9,12,13,19,21,22,27,30,31,36,37,40,46,48,49,54,55,57,63,64,66]
def witness : List Trajectory := [(32,0),(5,55),(10,66),(11,49),(0,1),(12,40),(40,22),(2,19),(33,46),(36,4),(3,9),(14,57),(15,31),(1,37),(16,13),(27,27),(29,36),(31,63),(34,54),(39,30),(42,12),(43,48)]

-- The exact endpoint/row/disjointness statement, rather than a weaker count test.
theorem sharp_lower : complement57 F0 ∧ complement57 F1 ∧ witness.length=22 ∧ fourSlicePacking F0 F1 witness := by
  unfold complement57 fourSlicePacking
  decide

#print axioms sharp_lower
end AffineNineFourSlice30
