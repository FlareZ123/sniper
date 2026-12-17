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


def nondegenerate (vertices : List Point) : Bool :=
  (consecutivePairs vertices).all (fun s => decide (s.1 != s.2))

def sameSupportingLine (s t : Point × Point) : Bool :=
  let d := sub s.2 s.1
  let e := sub t.2 t.1
  decide (cross d e = zero) && decide (cross (sub t.1 s.1) d = zero)

def noRepeatedSupport : List (Point × Point) → Bool
  | [] => true
  | s :: xs => xs.all (fun t => !(sameSupportingLine s t)) && noRepeatedSupport xs

def supportsDistinct (vertices : List Point) : Bool :=
  noRepeatedSupport (consecutivePairs vertices)

def inGridBox (p : Point) : Bool :=
  decide (0 <= p.x) && decide (p.x <= 4) && decide (0 <= p.y) &&
  decide (p.y <= 4) && decide (0 <= p.z) && decide (p.z <= 4)

theorem witness22_nondegenerate : nondegenerate vertices22 = true := by decide
theorem witness23_nondegenerate : nondegenerate vertices23 = true := by decide
theorem witness22_distinct_supports : supportsDistinct vertices22 = true := by decide
theorem witness23_distinct_supports : supportsDistinct vertices23 = true := by decide
theorem witness23_vertices_in_box : vertices23.all inGridBox = true := by decide

theorem witness22_has_22_links : (consecutivePairs vertices22).length = 22 := by decide
theorem witness23_has_23_links : (consecutivePairs vertices23).length = 23 := by decide
