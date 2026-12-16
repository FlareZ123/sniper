import Std

/-! Exact scalar certificate for Agent27's four coaxial sections.  Q2 represents
    a + b sqrt(2), with a,b rational.  The sign test is exact by comparing
    squares of nonnegative quantities; the geometric proof is in the manuscript. -/
namespace FourSections27

structure Q2 where
  a : Rat
  b : Rat
  deriving DecidableEq, Repr

def q (a : Rat) : Q2 := ⟨a, 0⟩
def s : Q2 := ⟨0, 1⟩
def add (u v : Q2) : Q2 := ⟨u.a + v.a, u.b + v.b⟩
def neg (u : Q2) : Q2 := ⟨-u.a, -u.b⟩
def sub (u v : Q2) : Q2 := add u (neg v)
def mul (u v : Q2) : Q2 := ⟨u.a * v.a + 2 * u.b * v.b, u.a * v.b + u.b * v.a⟩
def sq (u : Q2) : Q2 := mul u u

def nonneg (u : Q2) : Bool :=
  if u.b ≥ 0 then
    if u.a ≥ 0 then true else decide (2 * u.b * u.b ≥ u.a * u.a)
  else
    if u.a < 0 then false else decide (u.a * u.a ≥ 2 * u.b * u.b)

def le (u v : Q2) : Bool := nonneg (sub v u)

def a : Q2 := mul (q (1/2)) s -- 1/sqrt(2)
def b : Q2 := sub s (q 1)     -- sqrt(2)-1
def c : Q2 := add (q 1) s     -- sqrt(2)+1
def dx : Q2 := sub (q 1) a

theorem root_squared : sq s = q 2 := by decide +kernel
theorem reciprocal : mul a s = q 1 := by decide +kernel
theorem basic_bounds : le (q 0) a = true ∧ le a (q 1) = true ∧
    le (q 0) b = true ∧ le b (q 1) = true ∧
    le (q 0) dx = true ∧ le dx (q 1) = true := by decide +kernel

theorem circle_bound : le (add (sq a) (sq b)) (q 1) = true := by decide +kernel

theorem octagon_axis : mul c b = q 1 := by decide +kernel
theorem octagon_diagonal : add dx a = q 1 ∧
    add (mul c dx) (mul b a) = q 1 ∧ mul c dx = a := by decide +kernel

theorem octagon_top_disk : le (add (mul (q 4) (sq (q 0))) (sq (q 1))) (q 1) = true := by decide +kernel
theorem octagon_axis_disk : le (mul (q 4) (sq b)) (q 1) = true := by decide +kernel
theorem octagon_diagonal_disk : le (add (mul (q 4) (sq dx)) (sq a)) (q 1) = true := by decide +kernel

theorem octagon_section_coefficient : add (q 1) (mul (q 2) a) = c := by decide +kernel

theorem hexagon_vertex_disk : le (add (sq (q (1/2))) (sq (q (1/2)))) (q 1) = true := by decide +kernel

#print axioms root_squared
#print axioms reciprocal
#print axioms basic_bounds
#print axioms circle_bound
#print axioms octagon_axis
#print axioms octagon_diagonal
#print axioms octagon_top_disk
#print axioms octagon_axis_disk
#print axioms octagon_diagonal_disk
#print axioms octagon_section_coefficient
#print axioms hexagon_vertex_disk
end FourSections27
