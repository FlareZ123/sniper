import Std
open Lean.Grind Std
namespace GerdesCollar42
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

private theorem sq (x : R) : 0 ≤ x*x := by simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a := x))

def ns (x y : R) : R := x*x+y*y

def slack (x y : R) : R := 4-ns x y

def lin (a b x y : R) : R := a*x+b*y

def cubic (a b x y : R) : R := lin a b x y * slack x y

-- Coordinates scaled by 2, so unit-side corners have offsets +/-1.
-- h=(1-r^2)(x_1(1-r^2)+1/1000); 4000*h=125*lin*slack^2+slack.
def collarHeight (a b x y : R) : R := 125 * lin a b x y * (slack x y * slack x y) + slack x y

def fit (x y : R) : Prop :=
  ns (x+1) (y+1) ≤ 4 ∧ ns (x+1) (y-1) ≤ 4 ∧
  ns (x-1) (y+1) ≤ 4 ∧ ns (x-1) (y-1) ≤ 4

def level (a b x y : R) : Prop :=
  collarHeight a b (x+1) (y+1) = collarHeight a b (x+1) (y-1) ∧
  collarHeight a b (x+1) (y+1) = collarHeight a b (x-1) (y+1) ∧
  collarHeight a b (x+1) (y+1) = collarHeight a b (x-1) (y-1)

-- A useful exact rational center-radius estimate.
private theorem quadrant_radius (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : ns (x+1) (y+1) ≤ 4) : 16*ns x y ≤ 9 := by
  unfold ns at *
  have hxy := OrderedRing.mul_nonneg hx hy
  have hs : 0 ≤ x+y := by grind
  apply Classical.byContradiction
  intro hn
  have hh : 0 ≤ 23 - 32*(x+y) := by grind
  have hh' : 0 ≤ 23 + 32*(x+y) := by grind
  have hh2 := OrderedRing.mul_nonneg hh hh'
  grind

theorem fit_radius (x y : R) (hf : fit x y) : 16*ns x y ≤ 9 := by
  obtain ⟨hpp,hpm,hmp,hmm⟩ := hf
  by_cases hx : 0 ≤ x <;> by_cases hy : 0 ≤ y
  · exact quadrant_radius x y hx hy hpp
  · have h := quadrant_radius x (-y) hx (by grind) (by unfold ns at *; grind)
    unfold ns at *; grind
  · have h := quadrant_radius (-x) y (by grind) hy (by unfold ns at *; grind)
    unfold ns at *; grind
  · have h := quadrant_radius (-x) (-y) (by grind) (by grind) (by unfold ns at *; grind)
    unfold ns at *; grind

private theorem square_one_bounds (z : R) (h : 16*z*z ≤ 9) : -1 ≤ z ∧ z ≤ 1 := by
  constructor
  · apply Classical.byContradiction
    intro hn
    have h1 : z-1 ≤ 0 := by grind
    have h2 : z+1 ≤ 0 := by grind
    have hh := OrderedRing.mul_nonneg_of_nonpos_of_nonpos h1 h2
    grind
  · apply Classical.byContradiction
    intro hn
    have h1 : 0 ≤ z-1 := by grind
    have h2 : 0 ≤ z+1 := by grind
    have hh := OrderedRing.mul_nonneg h1 h2
    grind

theorem center_bounds (x y : R) (hf : fit x y) : -1 ≤ x ∧ x ≤ 1 ∧ -1 ≤ y ∧ y ≤ 1 := by
  have h := fit_radius x y hf
  unfold ns at h
  have hx := square_one_bounds x (by have hy := sq y; grind)
  have hy := square_one_bounds y (by have hx := sq x; grind)
  grind

theorem cauchy_unit (a b x y : R) (hu : a*a+b*b=1) : lin a b x y * lin a b x y ≤ ns x y := by
  have hh := sq (a*y-b*x)
  unfold lin ns
  have hid : (a*x+b*y)*(a*x+b*y)+(a*y-b*x)*(a*y-b*x) = (a*a+b*b)*(x*x+y*y) := by grind
  rw [hu] at hid
  grind

private theorem square_two_bounds (z : R) (h : z*z ≤ 4) : -2 ≤ z ∧ z ≤ 2 := by
  constructor
  · apply Classical.byContradiction
    intro hn
    have h1 : z-2 < 0 := by grind
    have h2 : z+2 < 0 := by grind
    have hh := OrderedRing.mul_pos (a := 2-z) (b := -2-z) (by grind) (by grind)
    grind
  · apply Classical.byContradiction
    intro hn
    have hh := OrderedRing.mul_pos (a := z-2) (b := z+2) (by grind) (by grind)
    grind

private theorem slack_bounds (x y : R) (h : ns x y ≤ 4) : 0 ≤ slack x y ∧ slack x y ≤ 4 := by
  have hx := sq x
  have hy := sq y
  unfold slack ns at *
  grind

private theorem height_nonneg (a b x y : R) (h : ns x y ≤ 4) (hl : 0 ≤ lin a b x y) :
    0 ≤ collarHeight a b x y := by
  obtain ⟨hg,_⟩ := slack_bounds x y h
  have hh := OrderedRing.mul_nonneg hl (sq (slack x y))
  unfold collarHeight
  grind

private theorem height_le_four (a b x y : R) (h : ns x y ≤ 4) (hl : lin a b x y ≤ 0) :
    collarHeight a b x y ≤ 4 := by
  obtain ⟨_,hg⟩ := slack_bounds x y h
  have hh := OrderedRing.mul_nonpos_of_nonpos_of_nonneg hl (sq (slack x y))
  unfold collarHeight
  grind

-- If all four perturbed heights agree, their common value is between 0 and 4.
theorem level_value_bounds (a b x y : R) (hf : fit x y) (hl : level a b x y) :
    0 ≤ collarHeight a b (x+1) (y+1) ∧ collarHeight a b (x+1) (y+1) ≤ 4 := by
  obtain ⟨hx0,hx1,hy0,hy1⟩ := center_bounds x y hf
  obtain ⟨hpp,hpm,hmp,hmm⟩ := hf
  obtain ⟨e1,e2,e3⟩ := hl
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b
  · have hs : 0 ≤ lin a b (x+1) (y+1) := by
      have h1 := OrderedRing.mul_nonneg ha (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonneg hb (show 0 ≤ y+1 by grind)
      unfold lin; grind
    have ht : lin a b (x-1) (y-1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos ha (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hb (show y-1 ≤ 0 by grind)
      unfold lin; grind
    exact ⟨height_nonneg a b _ _ hpp hs, by rw [e3]; exact height_le_four a b _ _ hmm ht⟩
  · have hs : 0 ≤ lin a b (x+1) (y-1) := by
      have h1 := OrderedRing.mul_nonneg ha (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show b ≤ 0 by grind) (show y-1 ≤ 0 by grind)
      unfold lin; grind
    have ht : lin a b (x-1) (y+1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos ha (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show b ≤ 0 by grind) (show 0 ≤ y+1 by grind)
      unfold lin; grind
    exact ⟨by rw [e1]; exact height_nonneg a b _ _ hpm hs, by rw [e2]; exact height_le_four a b _ _ hmp ht⟩
  · have hs : 0 ≤ lin a b (x-1) (y+1) := by
      have h1 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show a ≤ 0 by grind) (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonneg hb (show 0 ≤ y+1 by grind)
      unfold lin; grind
    have ht : lin a b (x+1) (y-1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show a ≤ 0 by grind) (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hb (show y-1 ≤ 0 by grind)
      unfold lin; grind
    exact ⟨by rw [e2]; exact height_nonneg a b _ _ hmp hs, by rw [e1]; exact height_le_four a b _ _ hpm ht⟩
  · have hs : 0 ≤ lin a b (x-1) (y-1) := by
      have h1 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show a ≤ 0 by grind) (show x-1 ≤ 0 by grind)
      have h2 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (show b ≤ 0 by grind) (show y-1 ≤ 0 by grind)
      unfold lin; grind
    have ht : lin a b (x+1) (y+1) ≤ 0 := by
      have h1 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show a ≤ 0 by grind) (show 0 ≤ x+1 by grind)
      have h2 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (show b ≤ 0 by grind) (show 0 ≤ y+1 by grind)
      unfold lin; grind
    exact ⟨by rw [e3]; exact height_nonneg a b _ _ hmm hs, height_le_four a b _ _ hpp ht⟩

-- The common value restriction forces the unperturbed scaled cubic small.
private theorem cubic_small_scalar (l g : R) (hl0 : -2 ≤ l) (hl1 : l ≤ 2)
    (hg0 : 0 ≤ g) (hg1 : g ≤ 4) (hh0 : 0 ≤ 125*l*(g*g)+g) (hh1 : 125*l*(g*g)+g ≤ 4) :
    -2 ≤ 7*(l*g) ∧ 7*(l*g) ≤ 2 := by
  have h0 : -4 ≤ 125*l*(g*g) := by grind
  have h1 : 125*l*(g*g) ≤ 4 := by grind
  have h2 : 125*(l*g)*(l*g) ≤ 8 := by
    by_cases h : 0 ≤ l
    · have hpos := OrderedRing.mul_nonneg h (sq g)
      have hb := OrderedRing.mul_le_mul_of_nonneg_right hl1 hpos
      grind
    · have hneg : 0 ≤ (-l)*(g*g) := OrderedRing.mul_nonneg (by grind) (sq g)
      have hle : -l ≤ 2 := by grind
      have hb := OrderedRing.mul_le_mul_of_nonneg_right hle hneg
      grind
  constructor
  · apply Classical.byContradiction
    intro hn
    have hh := OrderedRing.mul_pos (a := -2-7*(l*g)) (b := 2-7*(l*g)) (by grind) (by grind)
    grind
  · apply Classical.byContradiction
    intro hn
    have hh := OrderedRing.mul_pos (a := 7*(l*g)-2) (b := 7*(l*g)+2) (by grind) (by grind)
    grind

theorem cubic_small (a b x y : R) (hu : a*a+b*b=1) (hf : ns x y ≤ 4)
    (hh0 : 0 ≤ collarHeight a b x y) (hh1 : collarHeight a b x y ≤ 4) :
    -2 ≤ 7*cubic a b x y ∧ 7*cubic a b x y ≤ 2 := by
  obtain ⟨hl0,hl1⟩ := square_two_bounds (lin a b x y) (by have hh := cauchy_unit a b x y hu; grind)
  obtain ⟨hg0,hg1⟩ := slack_bounds x y hf
  unfold collarHeight at hh0 hh1
  exact cubic_small_scalar _ _ hl0 hl1 hg0 hg1 hh0 hh1

private theorem coeff_bound (A B a b : R) (ha0 : -1 ≤ a) (ha1 : a ≤ 1) (hb0 : -1 ≤ b) (hb1 : b ≤ 1)
    (hp0 : -2 ≤ 7*(A+B)) (hp1 : 7*(A+B) ≤ 2)
    (hm0 : -2 ≤ 7*(A-B)) (hm1 : 7*(A-B) ≤ 2) : 7*(a*A+b*B) ≤ 2 := by
  by_cases hA : 0 ≤ A <;> by_cases hB : 0 ≤ B
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right ha1 hA
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hb1 hB
    grind
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right ha1 hA
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hb0 (show 0 ≤ -B by grind)
    grind
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right ha0 (show 0 ≤ -A by grind)
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hb1 hB
    grind
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right ha0 (show 0 ≤ -A by grind)
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hb0 (show 0 ≤ -B by grind)
    grind

private theorem unit_component_bounds (a b : R) (hu : a*a+b*b=1) : -1 ≤ a ∧ a ≤ 1 ∧ -1 ≤ b ∧ b ≤ 1 := by
  have hsa := sq a
  have hsb := sq b
  have one_bound (z : R) (h : z*z ≤ 1) : -1 ≤ z ∧ z ≤ 1 := by
    constructor
    · apply Classical.byContradiction
      intro hn
      have hh := OrderedRing.mul_pos (a := 1-z) (b := -1-z) (by grind) (by grind)
      grind
    · apply Classical.byContradiction
      intro hn
      have hh := OrderedRing.mul_pos (a := z-1) (b := z+1) (by grind) (by grind)
      grind
  have ha := one_bound a (by grind)
  have hb := one_bound b (by grind)
  grind

-- Exact antipodal difference formulas, independent of the perturbation.
def ca (a b x y : R) : R := (2-ns x y)*a-2*lin a b x y*x
def cb (a b x y : R) : R := (2-ns x y)*b-2*lin a b x y*y

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem opposite_diffs (a b x y : R) :
    cubic a b (x+1) (y+1)-cubic a b (x-1) (y-1)=2*(ca a b x y+cb a b x y) ∧
    cubic a b (x+1) (y-1)-cubic a b (x-1) (y+1)=2*(ca a b x y-cb a b x y) := by
  simp only [cubic, lin, slack, ns, ca, cb]
  constructor <;> grind

theorem coeff_lower (a b x y : R) (hu : a*a+b*b=1) (hf : fit x y) :
    5 ≤ 16*(a*ca a b x y+b*cb a b x y) := by
  have h1 := cauchy_unit a b x y hu
  have h2 := fit_radius x y hf
  have he : a*ca a b x y+b*cb a b x y = 2-ns x y-2*(lin a b x y)*(lin a b x y) := by
    unfold ca cb
    have h : a*((2-ns x y)*a-2*lin a b x y*x)+b*((2-ns x y)*b-2*lin a b x y*y) =
        (2-ns x y)*(a*a+b*b)-2*(lin a b x y)*(lin a b x y) := by unfold lin; grind
    rw [hu] at h
    grind
  grind

-- Full unit-square nonexistence with positive boundary collar.
theorem no_level_unit (a b x y : R) (hu : a*a+b*b=1) (hf : fit x y) (hl : level a b x y) : False := by
  obtain ⟨v0,v1⟩ := level_value_bounds a b x y hf hl
  obtain ⟨h0,h1,h2,h3⟩ := hf
  obtain ⟨e1,e2,e3⟩ := hl
  obtain ⟨p0,p1⟩ := cubic_small a b (x+1) (y+1) hu h0 v0 v1
  obtain ⟨q0,q1⟩ := cubic_small a b (x+1) (y-1) hu h1 (by rw [←e1]; exact v0) (by rw [←e1]; exact v1)
  obtain ⟨r0,r1⟩ := cubic_small a b (x-1) (y+1) hu h2 (by rw [←e2]; exact v0) (by rw [←e2]; exact v1)
  obtain ⟨s0,s1⟩ := cubic_small a b (x-1) (y-1) hu h3 (by rw [←e3]; exact v0) (by rw [←e3]; exact v1)
  obtain ⟨dp,dm⟩ := opposite_diffs a b x y
  obtain ⟨a0,a1,b0,b1⟩ := unit_component_bounds a b hu
  have hcoef := coeff_bound (ca a b x y) (cb a b x y) a b a0 a1 b0 b1 (by grind) (by grind) (by grind) (by grind)
  have hlow := coeff_lower a b x y hu ⟨h0,h1,h2,h3⟩
  grind

-- Positive collar of the literal polynomial and zero on the circle.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem boundary_zero (a b x y : R) (hf : ns x y = 4) : collarHeight a b x y = 0 := by
  unfold collarHeight slack
  rw [hf]
  grind

theorem positive_collar (a b x y : R) (hu : a*a+b*b=1) (hg : 0 < slack x y)
    (hc : 250*slack x y < 1) : 0 < collarHeight a b x y := by
  have hf : ns x y ≤ 4 := by unfold slack at hg; grind
  obtain ⟨hl0,_⟩ := square_two_bounds (lin a b x y) (by have hh := cauchy_unit a b x y hu; grind)
  have he := OrderedRing.mul_le_mul_of_nonneg_right hl0 (show 0 ≤ slack x y by grind)
  have hp : 0 < 125*lin a b x y*slack x y+1 := by grind
  have h := OrderedRing.mul_pos hp hg
  unfold collarHeight
  grind

-- For diagonal coordinates c=(x,y), the vertices are (x±r,y),(x,y±r).
-- A fitted boundary vertex cannot have its opposite simultaneously on the boundary.
theorem no_opposite_boundary (x y r : R) (hr : 0 < r) (hr1 : r*r < 1)
    (hplus : ns (x+r) y = 1) (hminus : ns (x-r) y = 1)
    (hup : ns x (y+r) ≤ 1) (hdown : ns x (y-r) ≤ 1) : False := by
  unfold ns at *
  have hx : x*r = 0 := by grind
  have hx0 : x = 0 := by grind
  have hy : y*r = 0 := by grind
  have hy0 : y = 0 := by grind
  subst x
  subst y
  grind

-- If the plus vertex is on the unit circle, the opposite radius is at least |1-2r|.
theorem opposite_radius_lower (x y r : R) (hr : 0 < r)
    (hplus : ns (x+r) y = 1) : (1-2*r)*(1-2*r) ≤ ns (x-r) y := by
  have hysq := sq y
  have hx : x+r ≤ 1 := by
    apply Classical.byContradiction
    intro hn
    have hp := OrderedRing.mul_pos (a := x+r-1) (b := x+r+1) (by grind) (by grind)
    unfold ns at hplus
    grind
  have hm := OrderedRing.mul_nonneg (show 0 ≤ 1-(x+r) by grind) (show 0 ≤ r by grind)
  unfold ns at *
  grind

-- Literal unscaled degree-five polynomial and its exact scaled correspondence.
def physicalHeight (a b x y : R) : R :=
  (1-ns x y)*(lin a b x y*(1-ns x y)+1/1000)

theorem scaling_height (a b x y : R) : collarHeight a b (2*x) (2*y) = 4000*physicalHeight a b x y := by
  simp only [collarHeight, physicalHeight, slack, ns, lin]
  grind

theorem literal_no_level_unit (a b x y : R) (hu : a*a+b*b=1)
    (hpp : ns (x+1/2) (y+1/2) ≤ 1) (hpm : ns (x+1/2) (y-1/2) ≤ 1)
    (hmp : ns (x-1/2) (y+1/2) ≤ 1) (hmm : ns (x-1/2) (y-1/2) ≤ 1)
    (e1 : physicalHeight a b (x+1/2) (y+1/2) = physicalHeight a b (x+1/2) (y-1/2))
    (e2 : physicalHeight a b (x+1/2) (y+1/2) = physicalHeight a b (x-1/2) (y+1/2))
    (e3 : physicalHeight a b (x+1/2) (y+1/2) = physicalHeight a b (x-1/2) (y-1/2)) : False := by
  have hsc : ∀ t : R, 2*(t+1/2)=2*t+1 ∧ 2*(t-1/2)=2*t-1 := by
    intro t; constructor <;> grind
  obtain ⟨hx0,hx1⟩ := hsc x
  obtain ⟨hy0,hy1⟩ := hsc y
  have hf : fit (2*x) (2*y) := by
    unfold fit
    rw [←hx0,←hx1,←hy0,←hy1]
    unfold ns at *
    constructor
    · grind
    constructor
    · grind
    constructor <;> grind
  have hl : level a b (2*x) (2*y) := by
    unfold level
    rw [←hx0,←hx1,←hy0,←hy1]
    simp only [scaling_height,e1]
    grind
  exact no_level_unit a b _ _ hu hf hl

#print axioms fit_radius
#print axioms cauchy_unit
#print axioms level_value_bounds
#print axioms cubic_small
#print axioms opposite_diffs
#print axioms coeff_lower
#print axioms no_level_unit
#print axioms boundary_zero
#print axioms positive_collar
#print axioms no_opposite_boundary
#print axioms opposite_radius_lower
#print axioms scaling_height
#print axioms literal_no_level_unit
end GerdesCollar42
