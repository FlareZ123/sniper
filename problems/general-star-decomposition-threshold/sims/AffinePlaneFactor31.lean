import Std.Tactic

structure Vec3 where
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

abbrev Incidence := Vec3 × Vec3

def gf4Add (a b : Nat) : Nat :=
  if a = 0 then b else if b = 0 then a else
  if a = b then 0 else
  if (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) then 3 else
  if (a = 1 ∧ b = 3) ∨ (a = 3 ∧ b = 1) then 2 else
  1

def gf4Mul (a b : Nat) : Nat :=
  if a = 0 ∨ b = 0 then 0 else if a = 1 then b else if b = 1 then a else
  if a = 2 ∧ b = 2 then 3 else
  if (a = 2 ∧ b = 3) ∨ (a = 3 ∧ b = 2) then 1 else 2

def incident (p l : Vec3) : Bool :=
  gf4Add (gf4Add (gf4Mul p.x l.x) (gf4Mul p.y l.y)) (gf4Mul p.z l.z) == 0

def points : List Vec3 :=
  [⟨1,0,0⟩,⟨1,0,1⟩,⟨1,0,2⟩,⟨1,0,3⟩,
   ⟨1,1,0⟩,⟨1,1,1⟩,⟨1,1,2⟩,⟨1,1,3⟩,
   ⟨1,2,0⟩,⟨1,2,1⟩,⟨1,2,2⟩,⟨1,2,3⟩,
   ⟨1,3,0⟩,⟨1,3,1⟩,⟨1,3,2⟩,⟨1,3,3⟩,
   ⟨0,1,0⟩,⟨0,1,1⟩,⟨0,1,2⟩,⟨0,1,3⟩]

def lines : List Vec3 :=
  [⟨0,0,1⟩,⟨0,1,1⟩,⟨0,1,2⟩,⟨0,1,3⟩,
   ⟨1,0,1⟩,⟨1,0,2⟩,⟨1,0,3⟩,
   ⟨1,1,1⟩,⟨1,1,2⟩,⟨1,1,3⟩,
   ⟨1,2,1⟩,⟨1,2,2⟩,⟨1,2,3⟩,
   ⟨1,3,1⟩,⟨1,3,2⟩,⟨1,3,3⟩]

def selected : List Incidence :=
  [(⟨1,0,0⟩,⟨0,0,1⟩), (⟨1,0,0⟩,⟨0,1,1⟩),
   (⟨1,0,0⟩,⟨0,1,2⟩), (⟨1,0,0⟩,⟨0,1,3⟩),
   (⟨1,0,1⟩,⟨1,0,1⟩), (⟨1,0,1⟩,⟨1,1,1⟩),
   (⟨1,0,1⟩,⟨1,2,1⟩), (⟨1,0,1⟩,⟨1,3,1⟩),
   (⟨1,0,2⟩,⟨1,1,3⟩), (⟨1,0,2⟩,⟨1,2,3⟩),
   (⟨1,0,2⟩,⟨1,3,3⟩),
   (⟨1,0,3⟩,⟨1,0,2⟩), (⟨1,0,3⟩,⟨1,1,2⟩),
   (⟨1,0,3⟩,⟨1,2,2⟩),
   (⟨1,1,0⟩,⟨0,0,1⟩), (⟨1,1,0⟩,⟨1,1,2⟩),
   (⟨1,1,0⟩,⟨1,1,3⟩),
   (⟨1,1,1⟩,⟨0,1,1⟩), (⟨1,1,1⟩,⟨1,0,1⟩),
   (⟨1,1,1⟩,⟨1,3,2⟩),
   (⟨1,1,2⟩,⟨0,1,3⟩), (⟨1,1,2⟩,⟨1,0,3⟩),
   (⟨1,1,2⟩,⟨1,3,1⟩),
   (⟨1,1,3⟩,⟨0,1,2⟩), (⟨1,1,3⟩,⟨1,0,2⟩),
   (⟨1,1,3⟩,⟨1,3,3⟩),
   (⟨1,3,0⟩,⟨1,2,1⟩), (⟨1,3,0⟩,⟨1,2,2⟩),
   (⟨1,3,0⟩,⟨1,2,3⟩),
   (⟨1,3,2⟩,⟨1,0,3⟩), (⟨1,3,2⟩,⟨1,1,1⟩),
   (⟨1,3,2⟩,⟨1,3,2⟩)]

def pointCount (p : Vec3) : Nat :=
  (selected.filter (fun e => e.1 = p)).length

def lineCount (l : Vec3) : Nat :=
  (selected.filter (fun e => e.2 = l)).length

theorem points_card : points.length = 20 := by decide
theorem lines_card : lines.length = 16 := by decide
theorem selected_card : selected.length = 32 := by decide

theorem selected_incidences : ∀ e ∈ selected, incident e.1 e.2 = true := by decide

theorem every_line_selected_twice : ∀ l ∈ lines, lineCount l = 2 := by decide

theorem every_point_selected_zero_three_or_four :
    ∀ p ∈ points, pointCount p = 0 ∨ pointCount p = 3 ∨ pointCount p = 4 := by decide

theorem selected_point_degree_profile :
    (points.filter (fun p => pointCount p = 0)).length = 10 ∧
    (points.filter (fun p => pointCount p = 3)).length = 8 ∧
    (points.filter (fun p => pointCount p = 4)).length = 2 := by decide

#print axioms selected_incidences
#print axioms every_line_selected_twice
#print axioms every_point_selected_zero_three_or_four
