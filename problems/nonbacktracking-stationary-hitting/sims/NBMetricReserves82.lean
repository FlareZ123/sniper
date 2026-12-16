import Std

/-! Rational checks for the degree-eight dual on local degrees at most six,
    and for the metric-bead current moment. The graph reductions are analytic. -/
namespace NBMetricReserves82

def c : Rat := 1156379/17539800
def m1 : Rat := -6129403/38002900
def m2 : Rat := 2*m1
def m3 : Rat := -4172173/8769900
def h2 : Rat := 1/8+c-m3
def h4 : Rat := 1/8+c-m2
def h6 : Rat := 1/8+c-m1
def a : Rat := 17/14
def sigma : Rat := 57/224
def rootMax : Rat := 95320387/114008700
def s4 : Rat := 3*h4-17/14
def s6 : Rat := 3*h6-13/14
def K : Rat := 3-a-3*rootMax
def C : Rat := K+1/3+sigma

theorem h_two : h2 = 2/3 := by simp [h2,c,m3]; grind
theorem root_two : h2-m1 ≤ rootMax := by simp [h2,c,m3,m1,rootMax]; grind
theorem root_four : h4-m2 = rootMax := by simp [h4,c,m2,m1,rootMax]; grind
theorem root_six : h6-m3 ≤ rootMax := by simp [h6,c,m1,m3,rootMax]; grind
theorem reserves : 0 < s6 ∧ s6 < s4 := by simp [s6,s4,h6,h4,c,m1,m2]; grind
theorem nonsplit_two : 0 < 2*s6+3*(3/14)+K := by simp [s6,h6,c,m1,K,a,rootMax]; grind
theorem nonsplit_three : 0 < 3*s6+3*(3/14)+K := by simp [s6,h6,c,m1,K,a,rootMax]; grind
theorem nonsplit_four : 0 < 4*s6+2*(3/14)+K := by simp [s6,h6,c,m1,K,a,rootMax]; grind
theorem nonsplit_five_low : 0 < 5*s4+K := by simp [s4,h4,c,m2,m1,K,a,rootMax]; grind
theorem nonsplit_five_high : 0 < 5*s6+3/14+K := by simp [s6,h6,c,m1,K,a,rootMax]; grind
theorem nonsplit_six : 0 < 6*s6+K := by simp [s6,h6,c,m1,K,a,rootMax]; grind
theorem split_small_leaf : 0 < 2*s6+2*(3/14)-1/3 ∧ 0 < 2*s6+2*(3/14)-1/3+C := by simp [s6,h6,c,m1,C,K,a,rootMax,sigma]; grind
theorem split_large_leaf : 0 < 4*s6-1/3 ∧ 0 < 4*s6-1/3+C := by simp [s6,h6,c,m1,C,K,a,rootMax,sigma]; grind
theorem split_internal : 0 < 2*s6+sigma-1/3 ∧ 0 < 2*s6+sigma-1/3+C := by simp [s6,h6,c,m1,C,K,a,rootMax,sigma]; grind

theorem unit_chord (x : Rat) (hx : 0 ≤ x) (hmax : x ≤ 5/7) : x^2-(1-x)/2 ≤ a*x-1/2 := by
  have h := Rat.mul_nonneg hx (show 0 ≤ 5/7-x by grind)
  unfold a
  grind

theorem nonunit_chord_reduced (x f : Rat) (hx : 0 ≤ x) (hmax : x ≤ 1) (hf : f ≤ 3*x/2-1) : 3/14 ≤ a*x-1/2-f := by
  unfold a
  grind

theorem nonunit_chord_aux (l x z : Rat) (hl : 2 ≤ l) (hx : 0 ≤ x) (hmax : x ≤ 1) (hz : z*l=x*x) : z-l*(1-x)/2 ≤ 3*x/2-1 := by
  have hp : 0 < l := by grind
  have h1 := Rat.mul_nonneg hx (show 0 ≤ 1-x by grind)
  have h2 := Rat.mul_nonneg hx (show 0 ≤ l-2 by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ l-2 by grind) (show 0 ≤ 1-x by grind)
  have h4 : l*z ≤ l*(x/2) := by grind
  have h5 := Rat.le_of_mul_le_mul_left h4 hp
  grind

theorem derivative_margin (L : Rat) (hL : 2 ≤ L) : a*L < (L+1/3)^2/2 := by
  have h := Rat.mul_nonneg (show 0 ≤ L-2 by grind) (show 0 ≤ L-2 by grind)
  unfold a
  grind

theorem class_bound (r z : Rat) (hr : 2 ≤ r) (hz : 16*r*z=9) : r/3-3*a/4+1/24+z ≤ (r-1)/3-sigma := by
  have hp : 0 < 16*r := by grind
  have h1 : (16*r)*z ≤ (16*r)*(9/32) := by grind
  have h2 := Rat.le_of_mul_le_mul_left h1 hp
  unfold a sigma
  grind

theorem metric_moment (L D R grad : Rat) (h : grad=L/3-2*D/3-2*R) : L/4-grad/4=L/6+D/6+R/2 := by grind

theorem bead_junction_correction (Lbead Lj D R integral junction : Rat)
    (h : integral=(Lbead+Lj)/6+D/6+R/2) (hj : junction ≤ Lj/4) :
    Lbead/6-Lj/12+D/6+R/2 ≤ integral-junction := by grind

#print axioms h_two
#print axioms root_two
#print axioms root_four
#print axioms root_six
#print axioms reserves
#print axioms nonsplit_two
#print axioms nonsplit_three
#print axioms nonsplit_four
#print axioms nonsplit_five_low
#print axioms nonsplit_five_high
#print axioms nonsplit_six
#print axioms split_small_leaf
#print axioms split_large_leaf
#print axioms split_internal
#print axioms unit_chord
#print axioms nonunit_chord_reduced
#print axioms nonunit_chord_aux
#print axioms derivative_margin
#print axioms class_bound
#print axioms metric_moment
#print axioms bead_junction_correction

end NBMetricReserves82
