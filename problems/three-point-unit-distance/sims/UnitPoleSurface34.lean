import Lean

namespace UnitPoleSurface34

structure V where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def add (a b : V) : V := ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩
def sub (a b : V) : V := ⟨a.x - b.x, a.y - b.y, a.z - b.z⟩
def scale (t : Int) (a : V) : V := ⟨t*a.x, t*a.y, t*a.z⟩
def dot (a b : V) : Int := a.x*b.x + a.y*b.y + a.z*b.z
def cross (a b : V) : V :=
  ⟨a.y*b.z-a.z*b.y, a.z*b.x-a.x*b.z, a.x*b.y-a.y*b.x⟩
def normSq (a : V) : Int := dot a a
def distSq (a b : V) : Int := normSq (sub a b)

def points : Fin 6 → V
  | 0 => ⟨0, 0, 4⟩
  | 1 => ⟨0, 0, -4⟩
  | 2 => ⟨3, 0, 0⟩
  | 3 => ⟨0, 3, 0⟩
  | 4 => ⟨-3, 0, 0⟩
  | 5 => ⟨0, -3, 0⟩

def ellipsoidValue (v : V) : Int := 16*v.x*v.x + 16*v.y*v.y + 9*v.z*v.z

def onDiameterOneCircle (a b c d : V) : Bool :=
  let testPair := fun u v w t =>
    distSq u v == 25 &&
    dot (cross (sub v u) (sub w u)) (sub t u) == 0 &&
    normSq (sub (scale 2 w) (add u v)) == 25 &&
    normSq (sub (scale 2 t) (add u v)) == 25 &&
    normSq (sub (scale 2 u) (add u v)) == 25 &&
    normSq (sub (scale 2 v) (add u v)) == 25
  testPair a b c d || testPair a c b d || testPair a d b c ||
  testPair b c a d || testPair b d a c || testPair c d a b

theorem points_on_ellipsoid : ∀ i : Fin 6, ellipsoidValue (points i) = 144 := by decide

theorem pole_to_circle_points_are_unit :
  ∀ i : Fin 4,
    distSq (points 0) (points ⟨i.val + 2, by omega⟩) = 25 ∧
    distSq (points 1) (points ⟨i.val + 2, by omega⟩) = 25 := by decide

theorem poles_are_not_unit : distSq (points 0) (points 1) = 64 := by decide

def distinct4 (i j k l : Fin 6) : Bool :=
  decide (i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l)

theorem no_four_on_diameter_one_circle :
  ∀ i j k l : Fin 6,
    distinct4 i j k l = true →
      onDiameterOneCircle (points i) (points j) (points k) (points l) = false := by decide

end UnitPoleSurface34
