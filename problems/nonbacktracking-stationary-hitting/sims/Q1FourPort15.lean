import Std
set_option autoImplicit false
set_option warningAsError true
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000
namespace Q1FourPort15

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

private theorem mul_mono {a b c d : Rat} (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hab : a ≤ b) (hcd : c ≤ d) : a*c ≤ b*d := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hab hc
  have hb : 0 ≤ b := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hcd hb
  grind

-- A smaller cut bundle in a disjoint pair must exceed D/4.
theorem bundle_quadratic (v : Rat) : 0 < 2500*v^2-1300*v+253 := by
  have hs := sq_nonneg (50*v-13)
  grind

theorem bundle_factor (v : Rat) :
  (8/25+v)^2*(1-2*v)-2*v*(1-v)*(17/25-v) =
  3/2500+(1/4-v)*(2500*v^2-1300*v+253)/625 := by grind

theorem bundle_gate (v alpha : Rat) (hv0 : 0 ≤ v) (hv : v ≤ 1/4)
    (ha : alpha ≤ 17/25) :
    2*v*(1-v)*(alpha-v) < (1-alpha+v)^2*(1-2*v) := by
  have h1 : 0 ≤ (1/4-v)*(2500*v^2-1300*v+253) :=
    Rat.mul_nonneg (by grind) (Rat.le_of_lt (bundle_quadratic v))
  have he := bundle_factor v
  have h2 : 0 ≤ (17/25-alpha) * (2*(8/25+v)+(17/25-alpha)) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 ≤ (17/25-alpha) * (2*(8/25+v)+(17/25-alpha))*(1-2*v) :=
    Rat.mul_nonneg h2 (by grind)
  have h4 : 0 ≤ 2*v*(1-v)*(17/25-alpha) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  grind

-- For D >=20 the singleton cut edge necessary inequality is impossible.
theorem singleton_gate (D k : Rat) (hD : 20 ≤ D) (hk : k ≤ 17*D/25)
    (hk0 : 1 ≤ k) :
    2*(k-1)*(D-1) ≤ (D-k)^2*(D-2) := by
  have h1 : (3/10)*D ≤ D-k := by grind
  have h2 : 0 ≤ (3/10)*D := by grind
  have h3 : (3/10*D)*(3/10*D) ≤ (D-k)*(D-k) := mul_mono h2 h2 h1 h1
  have h4 : (9/10)*D ≤ D-2 := by grind
  have h5 : 0 ≤ (9/10)*D := by grind
  have h6 : (3/10*D)*(3/10*D)*(9/10*D) ≤ (D-k)*(D-k)*(D-2) :=
    mul_mono (Rat.mul_nonneg h2 h2) h5 h3 h4
  have h7 : 2*(k-1)*(D-1) ≤ (7/5*D)*D :=
    mul_mono (by grind) (by grind) (by grind) (by grind)
  have h8 : 0 ≤ D*D*(81/1000*D-7/5) :=
    Rat.mul_nonneg (sq_nonneg D) (by grind)
  grind

-- Exact reduced theta: equal marginal of the central and outer edge.
theorem theta_factor (h b q : Rat) :
  h*(b+q)*(b+h)+b*q*(b+h)-q*(b+q)*(b+h)-h*b*(b+q) =
    (h-q)*(q*b+q*h+b*h) := by grind

theorem theta_equal (h b q : Rat) (hh : 0<h) (hb : 0<b) (hq : 0<q)
    (he : h*(b+q)*(b+h)+b*q*(b+h)=q*(b+q)*(b+h)+h*b*(b+q)) :
    h=q := by
  have h1 : 0 < q*b+q*h+b*h := by
    have := Rat.mul_pos hq hb
    have := Rat.mul_pos hq hh
    have := Rat.mul_pos hb hh
    grind
  have hf := theta_factor h b q
  grind

-- P4 with normalized D=1. The smaller outer bundle h and larger j are >1/4.
-- Exact equal marginals imply G=h+j-g>1/2 and b(h-j+g)=h(j-g).
theorem theta_mass (h j g b : Rat) (hh : 1/4 < h) (hhj : h ≤ j)
    (hg : 0<g) (hk : h+j+g ≤ 17/25) (hG : 1/2 < h+j-g)
    (hb : 0<b) (he : b*(h-j+g)=h*(j-g)) : 41/72 < b := by
  have hgmax : g < 9/100 := by grind
  have hjg : 41/200 < j-g := by grind
  have hprod1 : (1/4:Rat)*(41/200) < h*(41/200) :=
    Rat.mul_lt_mul_of_pos_right hh (by grind)
  have hprod2 : h*(41/200) < h*(j-g) := Rat.mul_lt_mul_of_pos_left hjg (by grind)
  have hbg : b*(h-j+g) ≤ b*g := Rat.mul_le_mul_of_nonneg_left (by grind) (by grind)
  have hbmax : b*g < b*(9/100) := Rat.mul_lt_mul_of_pos_left hgmax hb
  grind

-- Direct internal edge: its length <=2 implies b+h/2<=G.
-- This contradicts exact theta equality for h<=j and g<h/2.
theorem theta_adjacent (h j g b : Rat) (hh : 1/4 < h) (hhj : h ≤ j)
    (hg : 0<g) (hk : h+j+g ≤ 17/25) (hG : 1/2 < h+j-g)
    (hb : 0<b) (he : b*(h-j+g)=h*(j-g))
    (hadj : b+h/2 ≤ h+j-g) : False := by
  have hgmax : g < 9/100 := by grind
  have hq : h/2 < j-g := by grind
  have hpos : 0<h*(j-g) := Rat.mul_pos (by grind) (by grind)
  have hd : 0 < h-j+g := by
    by_cases hd : 0 < h-j+g
    · exact hd
    · have hn' : 0 ≤ -(h-j+g) := by grind
      have hh' := Rat.mul_nonneg (Rat.le_of_lt hb) hn'
      grind
  have h1 : b ≤ h/2+(j-g) := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hd)
  have h3 := Rat.mul_pos (by grind : 0 < j-g-h/2) (by grind : 0 < h+j-g)
  grind

-- Nonadjacent internal ports: contraction upper bound b<=17/30
-- cannot coexist with the theta mass lower bound.
theorem theta_nonadjacent (h j g b : Rat) (hh : 1/4 < h) (hhj : h ≤ j)
    (hg : 0<g) (hk : h+j+g ≤ 17/25) (hG : 1/2 < h+j-g)
    (hb : 0<b) (he : b*(h-j+g)=h*(j-g))
    (hbound : b ≤ 17/30) : False := by
  have hf := theta_mass h j g b hh hhj hg hk hG hb he
  grind

-- With a common degree and two disjoint bundles of equal p, h=j.
theorem matching_equal (h j p : Rat) (hcut : 1 < (h+j)*p)
    (he : h*(1-h*p)=j*(1-j*p)) : h=j := by
  have hfac : (h-j)*(1-(h+j)*p)=0 := by grind
  by_cases hh : h < j
  · have hhpos : 0 < j-h := by grind
    have hkpos : 0 < (h+j)*p-1 := by grind
    have hp := Rat.mul_pos hhpos hkpos
    grind
  · by_cases hj : j < h
    · have hhpos : 0 < h-j := by grind
      have hkpos : 0 < (h+j)*p-1 := by grind
      have hp := Rat.mul_pos hhpos hkpos
      grind
    · grind

-- In the equal-degree matching case, x=h/d, p<2/d implies x>1/4.
-- The sum of shore resistances, in units R/h, is strictly below 9/8
-- when x<=17/50, but each shore is at least 3/5 in those units.
theorem equal_matching_scalar (x s : Rat) (hx : 1/4 < x) (hxmax : x ≤ 17/50)
    (hs : 6/5 ≤ s) (hupper : s*(1-2*x) < 4*x-1) : False := by
  have hp : 0 ≤ 1-2*x := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hs hp
  grind

theorem nonedge_shore_lower (x r s : Rat) (hx : 1/4 < x) (hxmax : x ≤ 17/50)
    (hr : 9/10 ≤ r) (hs : s*(1-x) ≥ 2*r*x) : 3/5 ≤ s := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hr (by grind : 0 ≤ x)
  by_cases hn : 3/5 ≤ s
  · exact hn
  · have h2 := Rat.mul_lt_mul_of_pos_right (by grind : s < 3/5) (by grind : 0 < 1-x)
    grind

-- The two comparison intervals are rational; check their exact margins.
theorem unequal_numeric :
    (2:Rat)/(1-2*(8/25))-(81/50)/(1-8/25) < (9/10)/(43/100)+(81/50)/(11/10) ∧
    (2:Rat)/(1-2*(17/50))-(81/50)/(1-17/50) < (9/10)/(9/25)+(81/50)/(11/10) ∧
    (17/25:Rat)+(11/9)*(17/50) < 11/10 := by grind

-- Matching support: i=j=0 in the flow gate forces h>D/4.
theorem matching_bundle_gate (D h k : Rat) (hD : 0<D) (hh : 0<h) (hhmax : 4*h ≤ D)
    (hk : k < D) : 2*h*(k-h) < (D-h)*(D-2*h) := by
  have h1 := Rat.mul_lt_mul_of_pos_left (by grind : k-h<D-h) (by grind : 0<2*h)
  have h2 := Rat.mul_le_mul_of_nonneg_left (by grind : 2*h≤D-2*h) (by grind : 0≤D-h)
  grind

-- For an equal-degree matching cut, even x<=3/8 is impossible when D>=6:
-- r=(1-1/d-1/D)/(1-2/d) >=5/6. Compare the no-direct-edge bound.
theorem stronger_matching_gate (x r : Rat) (hx : 0≤x) (hxmax : x≤3/8)
    (hr : 5/6≤r) : (4*x-1)*(1-x) ≤ 4*r*x*(1-2*x) := by
  have h1 : 0≤ 4*(r-5/6)*x := Rat.mul_nonneg (by grind) hx
  have h2 : 0≤ 4*(r-5/6)*x*(1-2*x) := Rat.mul_nonneg h1 (by grind)
  have h3 : 0≤ (3/8-x)*(8/3*x+8/3) := Rat.mul_nonneg (by grind) (by grind)
  grind

#print axioms bundle_quadratic
#print axioms bundle_factor
#print axioms bundle_gate
#print axioms singleton_gate
#print axioms theta_factor
#print axioms theta_equal
#print axioms theta_mass
#print axioms theta_adjacent
#print axioms theta_nonadjacent
#print axioms matching_equal
#print axioms equal_matching_scalar
#print axioms nonedge_shore_lower
#print axioms unequal_numeric
#print axioms matching_bundle_gate
#print axioms stronger_matching_gate
end Q1FourPort15
