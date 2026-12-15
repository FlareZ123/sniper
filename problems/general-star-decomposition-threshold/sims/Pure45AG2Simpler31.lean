import Std.Tactic

structure Vec31 where
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

abbrev Inc31 := Vec31 × Vec31

def gf4Add31 (a b : Nat) : Nat :=
  if a = 0 then b else if b = 0 then a else
  if a = b then 0 else
  if (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) then 3 else
  if (a = 1 ∧ b = 3) ∨ (a = 3 ∧ b = 1) then 2 else 1

def gf4Mul31 (a b : Nat) : Nat :=
  if a = 0 ∨ b = 0 then 0 else if a = 1 then b else if b = 1 then a else
  if a = 2 ∧ b = 2 then 3 else
  if (a = 2 ∧ b = 3) ∨ (a = 3 ∧ b = 2) then 1 else 2

def incident31 (p l : Vec31) : Bool :=
  gf4Add31 (gf4Add31 (gf4Mul31 p.x l.x) (gf4Mul31 p.y l.y)) (gf4Mul31 p.z l.z) == 0

def points31 : List Vec31 :=
  [⟨1,0,0⟩,⟨1,0,1⟩,⟨1,0,2⟩,⟨1,0,3⟩,
   ⟨1,1,0⟩,⟨1,1,1⟩,⟨1,1,2⟩,⟨1,1,3⟩,
   ⟨1,2,0⟩,⟨1,2,1⟩,⟨1,2,2⟩,⟨1,2,3⟩,
   ⟨1,3,0⟩,⟨1,3,1⟩,⟨1,3,2⟩,⟨1,3,3⟩,
   ⟨0,1,0⟩,⟨0,1,1⟩,⟨0,1,2⟩,⟨0,1,3⟩]

def lines31 : List Vec31 :=
  [⟨0,0,1⟩,⟨0,1,1⟩,⟨0,1,2⟩,⟨0,1,3⟩,
   ⟨1,0,1⟩,⟨1,0,2⟩,⟨1,0,3⟩,
   ⟨1,1,1⟩,⟨1,1,2⟩,⟨1,1,3⟩,
   ⟨1,2,1⟩,⟨1,2,2⟩,⟨1,2,3⟩,
   ⟨1,3,1⟩,⟨1,3,2⟩,⟨1,3,3⟩]

-- Four affine points on y=3 together with the four retained points at infinity.
def activePoints31 : List Vec31 :=
  [⟨1,3,0⟩,⟨1,3,1⟩,⟨1,3,2⟩,⟨1,3,3⟩,
   ⟨0,1,0⟩,⟨0,1,1⟩,⟨0,1,2⟩,⟨0,1,3⟩]

def activeFactor31 : List Inc31 :=
  activePoints31.flatMap fun p => (lines31.filter (fun l => incident31 p l)).map (fun l => (p, l))

def activePointCount31 (p : Vec31) : Nat :=
  (activeFactor31.filter (fun e => e.1 = p)).length

def activeLineCount31 (l : Vec31) : Nat :=
  (activeFactor31.filter (fun e => e.2 = l)).length

def pointDegree31 (p : Vec31) : Nat :=
  (lines31.filter (fun l => incident31 p l)).length

def lineDegree31 (l : Vec31) : Nat :=
  (points31.filter (fun p => incident31 p l)).length

theorem points_card31 : points31.length = 20 := by decide
theorem lines_card31 : lines31.length = 16 := by decide
theorem active_points_card31 : activePoints31.length = 8 := by decide
theorem active_factor_card31 : activeFactor31.length = 32 := by decide

theorem original_left_degree_four31 : ∀ p ∈ points31, pointDegree31 p = 4 := by decide
theorem original_right_degree_five31 : ∀ l ∈ lines31, lineDegree31 l = 5 := by decide

theorem active_factor_incident31 : ∀ e ∈ activeFactor31, incident31 e.1 e.2 = true := by decide

theorem active_right_degree_two31 : ∀ l ∈ lines31, activeLineCount31 l = 2 := by decide

theorem active_left_degree_zero_or_four31 :
    ∀ p ∈ points31, activePointCount31 p = 0 ∨ activePointCount31 p = 4 := by decide

theorem active_point_degree_profile31 :
    (points31.filter (fun p => activePointCount31 p = 0)).length = 12 ∧
    (points31.filter (fun p => activePointCount31 p = 4)).length = 8 := by decide
