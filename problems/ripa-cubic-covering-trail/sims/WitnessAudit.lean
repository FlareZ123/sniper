structure Point where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def zero : Point := ⟨0, 0, 0⟩
def sub (a b : Point) : Point := ⟨a.x - b.x, a.y - b.y, a.z - b.z⟩
def cross (a b : Point) : Point :=
  ⟨a.y * b.z - a.z * b.y,
   a.z * b.x - a.x * b.z,
   a.x * b.y - a.y * b.x⟩
def dot (a b : Point) : Int := a.x * b.x + a.y * b.y + a.z * b.z

def onSegment (p a b : Point) : Bool :=
  let d := sub b a
  let w := sub p a
  decide (cross w d = zero) && decide (0 <= dot w d) && decide (dot w d <= dot d d)

def consecutivePairs : List Point → List (Point × Point)
  | a :: b :: xs => (a, b) :: consecutivePairs (b :: xs)
  | _ => []

def covered (p : Point) (vertices : List Point) : Bool :=
  (consecutivePairs vertices).any (fun s => onSegment p s.1 s.2)

def grid : List Point :=
  (List.range 4).flatMap (fun x =>
    (List.range 4).flatMap (fun y =>
      (List.range 4).map (fun z => ⟨Int.ofNat x, Int.ofNat y, Int.ofNat z⟩)))

def vertices22 : List Point := [
  ⟨3,3,1⟩,⟨-1,3,1⟩,⟨2,0,1⟩,⟨2,4,3⟩,⟨2,0,3⟩,⟨-1,0,0⟩,
  ⟨3,0,0⟩,⟨0,3,3⟩,⟨0,0,3⟩,⟨3,3,0⟩,⟨0,3,0⟩,⟨3,-6,3⟩,
  ⟨3,4,3⟩,⟨0,1,0⟩,⟨4,1,0⟩,⟨1,4,3⟩,⟨1,-1,3⟩,⟨4,2,0⟩,
  ⟨0,2,0⟩,⟨0,0,2⟩,⟨0,5,2⟩,⟨3,-1,2⟩,⟨3,3,2⟩]

def vertices23 : List Point := [
  ⟨1,1,3⟩,⟨1,1,0⟩,⟨1,3,0⟩,⟨4,3,3⟩,⟨0,3,3⟩,⟨3,0,0⟩,
  ⟨3,4,0⟩,⟨3,0,4⟩,⟨0,3,1⟩,⟨0,0,1⟩,⟨4,0,1⟩,⟨0,4,1⟩,
  ⟨4,2,3⟩,⟨0,2,3⟩,⟨0,0,3⟩,⟨3,0,3⟩,⟨0,3,0⟩,⟨0,0,0⟩,
  ⟨2,0,0⟩,⟨2,4,0⟩,⟨4,0,2⟩,⟨0,0,2⟩,⟨0,4,2⟩,⟨3,1,2⟩]

def coveredCount (vertices : List Point) : Nat :=
  (grid.filter (fun p => covered p vertices)).length

def missing (vertices : List Point) : List Point :=
  grid.filter (fun p => !(covered p vertices))

theorem witness22_covers_63 : coveredCount vertices22 = 63 := by decide
theorem witness22_omits_only_301 : missing vertices22 = [⟨3,0,1⟩] := by decide
theorem witness23_covers_all : coveredCount vertices23 = 64 := by decide
theorem grid_has_64_points : grid.length = 64 := by decide
