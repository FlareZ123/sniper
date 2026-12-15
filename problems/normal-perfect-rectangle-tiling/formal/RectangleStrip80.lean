import Std

/-! Independent arithmetic and finite interval certificate for the bounded
rectangle strip. Integer endpoints have common denominator 1,000,000.
The real fixed-point existence, comparison and planar geometry are analytic.
-/
namespace RectangleStrip80

abbrev Bounds := Int × Int
abbrev Row := List Bounds

def D : Int := 1000000

def num1 (x y : Int) : Int :=
  (D - 2*x)*(D-x-y) - x*(D-x)

def num2 (x y z : Int) : Int :=
  (D - 2*x)*(D-x-y)*(D-x-z) - x*(D-x)*((D-x-y)+(D-x-z))

def positive1 (x y : Int) : Bool :=
  decide (0 < x ∧ x < D ∧ 0 < D-x-y ∧ 0 < num1 x y)

def negative1 (x y : Int) : Bool :=
  decide (0 < x ∧ x < D ∧ 0 < D-x-y ∧ num1 x y < 0)

def positive2 (x y z : Int) : Bool :=
  decide (0 < x ∧ x < D ∧ 0 < D-x-y ∧ 0 < D-x-z ∧ 0 < num2 x y z)

def negative2 (x y z : Int) : Bool :=
  decide (0 < x ∧ x < D ∧ 0 < D-x-y ∧ 0 < D-x-z ∧ num2 x y z < 0)

def intervalOK (p q : Bounds) : Bool :=
  decide (p.1 ≤ q.1 ∧ q.1 ≤ q.2 ∧ q.2 ≤ p.2)

def boundaryOK (a b next : Bounds) : Bool :=
  intervalOK a b && (a.1 == b.1 || positive1 b.1 next.2) &&
  (a.2 == b.2 || negative1 b.2 next.1)

def interiorOK (a b prev next : Bounds) : Bool :=
  intervalOK a b && (a.1 == b.1 || positive2 b.1 prev.2 next.2) &&
  (a.2 == b.2 || negative2 b.2 prev.1 next.1)

def rowOK (old new : Row) : Bool :=
  match old, new with
  | [a,b,c,d,e,t], [a',b',c',d',e',t'] =>
      boundaryOK a a' b && interiorOK b b' a c &&
      interiorOK c c' b d && interiorOK d d' c e &&
      interiorOK e e' d t && t == t'
  | _, _ => false

def initial : Row := [(100000,333334),(100000,250000),(100000,250000),
  (100000,250000),(100000,250000),(100000,250000)]
def row1 : Row := [(282870,315354),(193992,232577),(203464,232577),
  (203464,232577),(203464,232577),(100000,250000)]
def row2 : Row := [(287016,295837),(197784,204286),(207036,213824),
  (207036,212892),(205229,222137),(100000,250000)]
def row3 : Row := [(293530,294992),(201823,203478),(211865,213094),
  (209983,212361),(207142,221736),(100000,250000)]
def row4 : Row := [(293713,294086),(201989,202274),(211998,212402),
  (210097,211687),(207192,221403),(100000,250000)]
def row5 : Row := [(293984,294049),(202159,202240),(212184,212374),
  (210199,211669),(207256,221391),(100000,250000)]

-- All 50 endpoint transformations, with denominator signs, are checked here.
theorem exact_interval_certificate :
  rowOK initial row1 = true ∧ rowOK row1 row2 = true ∧
  rowOK row2 row3 = true ∧ rowOK row3 row4 = true ∧
  rowOK row4 row5 = true := by decide

theorem exact_minimum_width_bound : (row5[1]!).1 = 202159 := by decide

/-- Cross-multiplication identity for F with two neighbors, in unscaled
variables, when reciprocal witnesses are supplied. -/
theorem interior_numerator (x y z ix ia ip iq : Rat)
    (hx : x*ix=1) (ha : (1-x)*ia=1)
    (hp : (1-x-y)*ip=1) (hq : (1-x-z)*iq=1) :
    (ix-ia-ip-iq)*x*(1-x)*(1-x-y)*(1-x-z) =
      (1-2*x)*(1-x-y)*(1-x-z)-x*(1-x)*((1-x-y)+(1-x-z)) := by grind

/-- The boundary form has only one neighbor. -/
theorem boundary_numerator (x y ix ia ip : Rat)
    (hx : x*ix=1) (ha : (1-x)*ia=1) (hp : (1-x-y)*ip=1) :
    (ix-ia-ip)*x*(1-x)*(1-x-y) =
      (1-2*x)*(1-x-y)-x*(1-x) := by grind

/-- Exact relation for differences of two neighboring-root solutions. -/
theorem root_difference (l m n d e f : Rat)
    (h : -l*d=m*(d+e)+n*(d+f)) :
    (l+m+n)*d = -(m*e+n*f) := by grind

/-- Uniform local contraction bound. `D` here is a nonnegative upper
bound on the input differences, not the certificate denominator. -/
theorem contraction_upper (l m n d e f r : Rat)
    (hl : 9 ≤ l) (hm : 0 ≤ m ∧ m ≤ 9) (hn : 0 ≤ n ∧ n ≤ 9)
    (hr : 0 ≤ r) (he : -r ≤ e ∧ e ≤ r) (hf : -r ≤ f ∧ f ≤ r)
    (h : (l+m+n)*d=-(m*e+n*f)) : 3*d ≤ 2*r := by
  have h1 := Rat.mul_le_mul_of_nonneg_left he.1 hm.1
  have h2 := Rat.mul_le_mul_of_nonneg_left hf.1 hn.1
  have h3 := Rat.mul_le_mul_of_nonneg_right (show m+n ≤ 2*l by grind) hr
  by_cases hc : 3*d ≤ 2*r
  · exact hc
  · have h4 := Rat.mul_lt_mul_of_pos_left (show 2*r < 3*d by grind) (show 0<l+m+n by grind)
    grind

theorem contraction_two_sided (l m n d e f r : Rat)
    (hl : 9 ≤ l) (hm : 0 ≤ m ∧ m ≤ 9) (hn : 0 ≤ n ∧ n ≤ 9)
    (hr : 0 ≤ r) (he : -r ≤ e ∧ e ≤ r) (hf : -r ≤ f ∧ f ≤ r)
    (h : (l+m+n)*d=-(m*e+n*f)) : -2*r ≤ 3*d ∧ 3*d ≤ 2*r := by
  have hu := contraction_upper l m n d e f r hl hm hn hr he hf h
  have hd := contraction_upper l m n (-d) (-e) (-f) r hl hm hn hr
    (by grind) (by grind) (by grind)
  grind

-- A rational scaling interval exists: m = 202159/10^6, M = 1987/1000.
-- The inequality is exactly (1-m) < m M².
theorem strict_scaling_window :
    (797841: Int)*1000000 < 202159*1987^2 := by decide

theorem improved_aspect_limit : (20:Int)*1987^2 < 79*1000000 := by decide

theorem improved_perimeter_limit : (2:Int)*(1987^2+1000000) < 4981*1987 := by decide

end RectangleStrip80
#print axioms RectangleStrip80.exact_interval_certificate
#print axioms RectangleStrip80.exact_minimum_width_bound
#print axioms RectangleStrip80.interior_numerator
#print axioms RectangleStrip80.boundary_numerator
#print axioms RectangleStrip80.root_difference
#print axioms RectangleStrip80.contraction_two_sided
#print axioms RectangleStrip80.strict_scaling_window
#print axioms RectangleStrip80.improved_aspect_limit
#print axioms RectangleStrip80.improved_perimeter_limit
