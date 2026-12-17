import Std

namespace GridUnique

def cube (x : Int) : Prop := And (-1 <= x) (x <= 1)

def common (x y : Int) : Int := if x = y then x else 0

theorem midpoint_support (x y z : Int) (hx : cube x) (hy : cube y)
    (hz : cube z) (h : y + z = 2*x) : y = 0 <-> z = 0 := by
  simp [cube] at hx hy hz
  omega

theorem midpoint_preserves (x y z : Int) (hx : cube x) (hy : cube y)
    (hz : cube z) (h : y + z = 2*x) (hn : Ne x 0) : And (y = x) (z = x) := by
  simp [cube] at hx hy hz
  omega

theorem midpoint_join (x y z w : Int) (hx : cube x) (hy : cube y)
    (hz : cube z) (h : y + z = 2*x) (hw : Ne z 0 -> w = z) :
    common y w = x := by
  simp [cube] at hx hy hz
  unfold common
  split <;> (by_cases hz0 : z = 0 <;> (try have := hw hz0) <;> omega)

theorem midpoint_separation (x y z w : Int) (hx : cube x) (hy : cube y)
    (hz : cube z) (h : y + z = 2*x) (hne : Ne y z) :
    Not (And (Ne y 0 -> w = y) (Ne z 0 -> w = z)) := by
  simp [cube] at hx hy hz
  intro hcompat
  have hy0 : Ne y 0 := by omega
  have hz0 : Ne z 0 := by omega
  have heq1 := hcompat.1 hy0
  have heq2 := hcompat.2 hz0
  omega

theorem common_assoc (x y z : Int) : common (common x y) z = common x (common y z) := by
  unfold common
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem common_idem (x : Int) : common x x = x := by simp [common]

theorem common_comm (x y : Int) : common x y = common y x := by
  unfold common
  split <;> split <;> omega

theorem repr_one (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    a*b = 1 <-> And (a = 1) (b = 1) := by
  constructor
  · intro h
    have h1 := Nat.le_mul_of_pos_right a hb
    have h2 := Nat.le_mul_of_pos_left b ha
    omega
  · intro h
    simp [h.1, h.2]

theorem repr_two (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    a*b = 2 <-> Or (And (a = 1) (b = 2)) (And (a = 2) (b = 1)) := by
  constructor
  · intro h
    have h1 := Nat.le_mul_of_pos_right a hb
    have h2 := Nat.le_mul_of_pos_left b ha
    have h3 : a <= 2 := by omega
    have h4 : b <= 2 := by omega
    have ha12 : Or (a = 1) (a = 2) := by omega
    have hb12 : Or (b = 1) (b = 2) := by omega
    rcases ha12 with ha1 | ha2 <;> rcases hb12 with hb1 | hb2 <;> simp_all
  · intro h
    rcases h with h | h <;> simp [h.1, h.2]

#print axioms midpoint_support
#print axioms midpoint_preserves
#print axioms midpoint_join
#print axioms midpoint_separation
#print axioms common_assoc
#print axioms common_idem
#print axioms common_comm
#print axioms repr_one
#print axioms repr_two
end GridUnique
