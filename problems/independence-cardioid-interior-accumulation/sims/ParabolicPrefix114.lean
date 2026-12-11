import Std
set_option warningAsError true
open Lean.Grind
namespace ParabolicPrefix114

section Algebra
variable {F : Type} [Field F]

def g (t z : F) : F := 1+t/z

-- H_1(v)=g_{-c}(v), and its reciprocal has the claimed pole expansion.
theorem base_reciprocal (c v : F) (hv : v ≠ 0) (hvc : v ≠ c) :
    1/g (-c) v = 1+c/(v-c) := by
  unfold g
  grind

theorem prefix_difference (p c v : F) (hv : v ≠ 0) :
    g ((p-1)*c) v-p = (1-p)*(v-c)/v := by
  unfold g
  grind

theorem prefix_reciprocal (s b p c v : F) (hv : v ≠ 0)
    (hp : p ≠ 1) (hvc : v ≠ c) :
    s+b*p/(g ((p-1)*c) v-p) =
      (s+b*p/(1-p))+(b*p/(1-p))*c/(v-c) := by
  rw [prefix_difference p c v hv]
  grind

theorem cone_rescale (s b p w z : F) (hw : w ≠ 0)
    (h : w=1-p) (hz : 1+z ≠ 0) :
    s+b*p/(1+w*z-p) = s+(b*p/(1-p))/(1+z) := by
  grind

theorem inverse_disk_identity (x y p q r : F) :
    (x*x+y*y-r*r)*(p*p+q*q)-2*(x*p-y*q)+1 =
    (x*p-y*q-1)^2+(x*q+y*p)^2-r*r*(p*p+q*q) := by grind

theorem base_value (s b c : F) (_hc : c ≠ 1) :
    s+b*c/(1-c) = s+(b*c/(1-c)) := by rfl

theorem reciprocal_ratio_product (p b a : F) (hp : p ≠ 0) (hp1 : p ≠ 1)
    (h : a*b=1) : ((1-p)/p*a)*(b*p/(1-p))=1 := by grind
end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

theorem parabola_bound (m x y c : F) (hm : 0 ≤ m)
    (h : m ≤ x+c) (hn : m*m=x*x+y*y) : y*y ≤ 2*c*x+c*c := by
  have h2 : 0 ≤ (x+c-m)*(x+c+m) :=
    OrderedRing.mul_nonneg (by grind) (by grind)
  grind

theorem disk_radius_lower (D R : F) (hD : 0 < D) (hD4 : D ≤ 4)
    (hR : 4*(R*D)=1) : 1 ≤ 16*R := by
  have hr : 0 < R := by
    by_cases h : 0 < R
    · exact h
    · have hneg : 0 ≤ -R := by grind
      have hh : 0 ≤ (-R)*D := OrderedRing.mul_nonneg hneg (by grind)
      have hh4 : 0 ≤ 4*((-R)*D) := OrderedRing.mul_nonneg (by grind) hh
      grind
  have h4 : R*D ≤ R*4 := OrderedRing.mul_le_mul_of_nonneg_left hD4 (by grind)
  have h44 : 4*(R*D) ≤ 4*(R*4) := OrderedRing.mul_le_mul_of_nonneg_left (by grind) (by grind)
  grind

theorem vertical_disk_bound (x y r c : F) (_hr : 0 ≤ r)
    (hplus : (y+r)*(y+r) ≤ 2*c*x+c*c)
    (hminus : (y-r)*(y-r) ≤ 2*c*x+c*c) :
    r*r ≤ 2*c*x+c*c := by
  have hy : 0 ≤ y*y := by
    by_cases h : 0 ≤ y
    · exact OrderedRing.mul_nonneg h h
    · have h' : 0 ≤ (-y)*(-y) := OrderedRing.mul_nonneg (by grind) (by grind)
      grind
  grind

theorem quadratic_growth (b a q : F) (ha : 0 ≤ a) (hq : 0 ≤ q)
    (h : b*b ≤ a*b+q*q) : b ≤ a+q := by
  by_cases hn : b ≤ a+q
  · exact hn
  · have hb : 0 < b := by grind
    have h1 : 0 < b*(b-a-q) := OrderedRing.mul_pos hb (by grind)
    have h2 : 0 ≤ q*(b-q) := OrderedRing.mul_nonneg hq (by grind)
    grind

theorem root_growth_step (y z M : F) (hy : 0 ≤ y) (_hz : 0 ≤ z)
    (hM : 0 ≤ M) (h : z*z ≤ y*y+M*y) : z ≤ y+M/2 := by
  by_cases hn : z ≤ y+M/2
  · exact hn
  · have h1 : 0 < (z-y-M/2)*(z+y+M/2) :=
      OrderedRing.mul_pos (by grind) (by grind)
    have h2 : 0 ≤ M*M := OrderedRing.mul_nonneg hM hM
    grind

theorem reciprocal_lower (a b M : F) (ha : 0 < a) (_hM : 0 < M)
    (hab : a*b=1) (hb : b ≤ M) : 1 ≤ a*M := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hb (by grind : 0 ≤ a)
  grind
end Ordered

#print axioms base_reciprocal
#print axioms prefix_difference
#print axioms prefix_reciprocal
#print axioms cone_rescale
#print axioms inverse_disk_identity
#print axioms reciprocal_ratio_product
#print axioms parabola_bound
#print axioms disk_radius_lower
#print axioms vertical_disk_bound
#print axioms quadratic_growth
#print axioms root_growth_step
#print axioms reciprocal_lower
end ParabolicPrefix114
