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
  [(⟨1,3,0⟩,⟨0,0,1⟩), (⟨1,1,0⟩,⟨0,0,1⟩),
   (⟨1,0,0⟩,⟨0,1,1⟩), (⟨1,1,1⟩,⟨0,1,1⟩),
   (⟨1,3,2⟩,⟨0,1,2⟩), (⟨1,0,0⟩,⟨0,1,2⟩),
   (⟨1,0,0⟩,⟨0,1,3⟩), (⟨1,1,2⟩,⟨0,1,3⟩),
   (⟨1,0,1⟩,⟨1,0,1⟩), (⟨1,1,1⟩,⟨1,0,1⟩),
   (⟨1,0,3⟩,⟨1,0,2⟩), (⟨1,1,3⟩,⟨1,0,2⟩),
   (⟨1,3,2⟩,⟨1,0,3⟩), (⟨1,0,2⟩,⟨1,0,3⟩),
   (⟨1,3,2⟩,⟨1,1,1⟩), (⟨1,0,1⟩,⟨1,1,1⟩),
   (⟨1,0,3⟩,⟨1,1,2⟩), (⟨1,1,0⟩,⟨1,1,2⟩),
   (⟨1,0,2⟩,⟨1,1,3⟩), (⟨1,1,0⟩,⟨1,1,3⟩),
   (⟨1,3,0⟩,⟨1,2,1⟩), (⟨1,1,3⟩,⟨1,2,1⟩),
   (⟨1,3,0⟩,⟨1,2,2⟩), (⟨1,1,2⟩,⟨1,2,2⟩),
   (⟨1,3,0⟩,⟨1,2,3⟩), (⟨1,1,1⟩,⟨1,2,3⟩),
   (⟨1,0,1⟩,⟨1,3,1⟩), (⟨1,1,2⟩,⟨1,3,1⟩),
   (⟨1,3,2⟩,⟨1,3,2⟩), (⟨1,0,3⟩,⟨1,3,2⟩),
   (⟨1,0,2⟩,⟨1,3,3⟩), (⟨1,1,3⟩,⟨1,3,3⟩)]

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


-- The four-element coefficient table is a field: the finite field axioms are
-- exhaustively kernel-checked on Fin 4, and the Nat coordinate tables above
-- agree with these operations on their declared range.
abbrev F4 := Fin 4

def f4Add (a b : F4) : F4 :=
  match a.val, b.val with
  | 0, _ => b
  | _, 0 => a
  | 1, 1 => 0
  | 1, 2 => 3
  | 1, 3 => 2
  | 2, 1 => 3
  | 2, 2 => 0
  | 2, 3 => 1
  | 3, 1 => 2
  | 3, 2 => 1
  | 3, 3 => 0
  | _, _ => 0

def f4Mul (a b : F4) : F4 :=
  match a.val, b.val with
  | 0, _ => 0
  | _, 0 => 0
  | 1, _ => b
  | _, 1 => a
  | 2, 2 => 3
  | 2, 3 => 1
  | 3, 2 => 1
  | 3, 3 => 2
  | _, _ => 0

theorem f4_add_comm : ∀ a b : F4, f4Add a b = f4Add b a := by decide
theorem f4_add_assoc : ∀ a b c : F4, f4Add (f4Add a b) c = f4Add a (f4Add b c) := by decide
theorem f4_zero_add : ∀ a : F4, f4Add 0 a = a := by decide
theorem f4_add_zero : ∀ a : F4, f4Add a 0 = a := by decide
theorem f4_add_self : ∀ a : F4, f4Add a a = 0 := by decide
theorem f4_mul_comm : ∀ a b : F4, f4Mul a b = f4Mul b a := by decide
theorem f4_mul_assoc : ∀ a b c : F4, f4Mul (f4Mul a b) c = f4Mul a (f4Mul b c) := by decide
theorem f4_one_mul : ∀ a : F4, f4Mul 1 a = a := by decide
theorem f4_mul_one : ∀ a : F4, f4Mul a 1 = a := by decide
theorem f4_zero_mul : ∀ a : F4, f4Mul 0 a = 0 := by decide
theorem f4_mul_zero : ∀ a : F4, f4Mul a 0 = 0 := by decide
theorem f4_zero_ne_one : (0 : F4) ≠ 1 := by decide
theorem f4_left_distrib : ∀ a b c : F4, f4Mul a (f4Add b c) = f4Add (f4Mul a b) (f4Mul a c) := by decide
theorem f4_right_distrib : ∀ a b c : F4, f4Mul (f4Add a b) c = f4Add (f4Mul a c) (f4Mul b c) := by decide
theorem f4_nonzero_inverse : ∀ a : F4, a ≠ 0 → ∃ b : F4, f4Mul a b = 1 := by decide

theorem gf4Add_agrees_with_field (a b : Nat) (ha : a < 4) (hb : b < 4) :
    gf4Add a b = (f4Add ⟨a, ha⟩ ⟨b, hb⟩).val := by
  interval_cases a <;> interval_cases b <;> decide

theorem gf4Mul_agrees_with_field (a b : Nat) (ha : a < 4) (hb : b < 4) :
    gf4Mul a b = (f4Mul ⟨a, ha⟩ ⟨b, hb⟩).val := by
  interval_cases a <;> interval_cases b <;> decide

def pointDegree (p : Vec3) : Nat :=
  (lines.filter (fun l => incident p l)).length

def lineDegree (l : Vec3) : Nat :=
  (points.filter (fun p => incident p l)).length

def normalized (v : Vec3) : Prop :=
  v.x = 1 ∨ (v.x = 0 ∧ v.y = 1) ∨ (v.x = 0 ∧ v.y = 0 ∧ v.z = 1)

theorem points_normalized : ∀ p ∈ points, normalized p := by decide
theorem lines_normalized : ∀ l ∈ lines, normalized l := by decide
theorem every_point_degree_four : ∀ p ∈ points, pointDegree p = 4 := by decide
theorem every_line_degree_five : ∀ l ∈ lines, lineDegree l = 5 := by decide


-- The certificate is generated from a perfect matching between the eight
-- exceptional lines (those through either extra point) and the eight base
-- points on y=0 or y=1.
def basePoints : List Vec3 :=
  [⟨1,0,0⟩,⟨1,0,1⟩,⟨1,0,2⟩,⟨1,0,3⟩,
   ⟨1,1,0⟩,⟨1,1,1⟩,⟨1,1,2⟩,⟨1,1,3⟩]

def extraPoints : List Vec3 := [⟨1,3,0⟩, ⟨1,3,2⟩]

def extraLines : List Vec3 :=
  [⟨0,0,1⟩,⟨1,2,1⟩,⟨1,2,3⟩,⟨1,2,2⟩,
   ⟨1,0,3⟩,⟨1,1,1⟩,⟨1,3,2⟩,⟨0,1,2⟩]

def matching : List (Vec3 × Vec3) :=
  [(⟨0,0,1⟩,⟨1,0,0⟩),
   (⟨1,2,1⟩,⟨1,0,1⟩),
   (⟨1,2,3⟩,⟨1,0,2⟩),
   (⟨1,2,2⟩,⟨1,0,3⟩),
   (⟨1,0,3⟩,⟨1,1,2⟩),
   (⟨1,1,1⟩,⟨1,1,0⟩),
   (⟨1,3,2⟩,⟨1,1,1⟩),
   (⟨0,1,2⟩,⟨1,1,3⟩)]

def matchingLineCount (l : Vec3) : Nat :=
  (matching.filter (fun e => e.1 = l)).length

def matchingPointCount (p : Vec3) : Nat :=
  (matching.filter (fun e => e.2 = p)).length

theorem base_points_card : basePoints.length = 8 := by decide
theorem extra_points_card : extraPoints.length = 2 := by decide
theorem extra_lines_card : extraLines.length = 8 := by decide
theorem matching_card : matching.length = 8 := by decide
theorem matching_incident : ∀ e ∈ matching, incident e.2 e.1 = true := by decide
theorem matching_covers_extra_lines :
    ∀ l ∈ extraLines, matchingLineCount l = 1 := by decide
theorem matching_covers_base_points :
    ∀ p ∈ basePoints, matchingPointCount p = 1 := by decide
