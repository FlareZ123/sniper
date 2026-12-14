import Lean
import Std

/- Rational algebraic core of the triangle-multiplicity argument.
   The manuscript supplies the real geometric/slice and cardinality bridges. -/
namespace TriangleMultiplicity6

set_option maxHeartbeats 1000000

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a := 0) (b := x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have h2 := Rat.mul_nonneg hn hn
    grind

theorem tent_product (x : Rat) : 4*x*(1-x) ≤ 1 := by
  have h := sq_nonneg (2*x-1)
  grind

theorem width_tent (l h y : Rat) (hl : 0 ≤ l) (hh : 0 < h) :
    4*y*(l*(h-y)) ≤ l*h*h := by
  have hs := sq_nonneg (2*y-h)
  have hp := Rat.mul_nonneg hl hs
  grind

def arch (x : Rat) : Rat := 1+x*(1-x)

def lower (t y : Rat) : Rat := t*(y-1)
def upper (t y : Rat) : Rat := 2-y+t*(y-1)

theorem arch_containment (x t : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    0 ≤ arch x ∧ lower t (arch x) ≤ x ∧ x ≤ upper t (arch x) := by
  have h1 : 0 ≤ 1-x := by grind
  have h2 : 0 ≤ 1-t := by grind
  have hd := Rat.mul_nonneg hx0 h1
  have ha := Rat.mul_nonneg ht0 hx0
  have hb := Rat.mul_nonneg h2 h1
  have hc := Rat.mul_nonneg ht0 h1
  have he := Rat.mul_nonneg h2 hx0
  have hl := Rat.mul_nonneg hx0 (show 0 ≤ 1-t*(1-x) by grind)
  have hr := Rat.mul_nonneg h1 (show 0 ≤ 1-(1-t)*x by grind)
  unfold arch lower upper
  grind

theorem square_containment (x y t : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hy0 : 0 ≤ y) (hy1 : y ≤ 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    0 ≤ y ∧ lower t y ≤ x ∧ x ≤ upper t y := by
  have h1 : 0 ≤ 1-y := by grind
  have h2 : 0 ≤ 1-t := by grind
  have h3 := Rat.mul_nonneg h1 ht0
  have h4 := Rat.mul_nonneg h1 h2
  unfold lower upper
  grind

theorem tangent_gap (x a : Rat) :
    arch a + (1-2*a)*(x-a) - arch x = (x-a)*(x-a) := by
  unfold arch
  grind

theorem strict_tangent (x a : Rat) (hne : x ≠ a) :
    arch x < arch a + (1-2*a)*(x-a) := by
  have h := tangent_gap x a
  have hsq := sq_nonneg (x-a)
  have hn : (x-a)*(x-a) ≠ 0 := by grind
  grind

def sideLeft2 (t : Rat) : Rat := 4+4*t*t
def sideRight2 (t : Rat) : Rat := 4+4*(1-t)*(1-t)

theorem largest_side (t : Rat) (ht0 : 0 ≤ t) (ht1 : t ≤ 1/2) :
    4 ≤ sideRight2 t ∧ sideLeft2 t ≤ sideRight2 t := by
  have h := sq_nonneg (1-t)
  unfold sideLeft2 sideRight2
  grind

theorem largest_strict (s t : Rat) (hs : 0 ≤ s) (hst : s < t) (ht : t ≤ 1/2) :
    sideRight2 t < sideRight2 s := by
  have h1 : 0 < t-s := by grind
  have h2 : 0 < 2-s-t := by grind
  have hp := Rat.mul_pos h1 h2
  unfold sideRight2
  grind

theorem base_length_apex (a b s t h : Rat) (hgap : (s-t)*h = b-a) :
    (b-t*h)-(a-s*h) = 2*(b-a) ∧ a+s*h=b+t*h := by grind

theorem sum_sides_nonconstant (s t q : Rat) (hst : s ≠ t) (hne : s+t ≠ q) :
    s*s+(q-s)*(q-s) ≠ t*t+(q-t)*(q-t) := by
  intro h
  have hz : (s-t)*(s+t-q) = 0 := by grind
  grind

#print axioms tent_product
#print axioms width_tent
#print axioms arch_containment
#print axioms square_containment
#print axioms tangent_gap
#print axioms strict_tangent
#print axioms largest_side
#print axioms largest_strict
#print axioms base_length_apex
#print axioms sum_sides_nonconstant
end TriangleMultiplicity6
