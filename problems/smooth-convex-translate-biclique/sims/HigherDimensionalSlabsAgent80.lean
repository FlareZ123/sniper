import Std

/-! Finite rational core of the thin-slab / volume-product lower bound.
The measure/occupancy and external incidence theorem are analytic. -/
namespace HigherDimensionalSlabsAgent80

abbrev Vec2 := Rat × Rat
abbrev Point := Vec2 × Rat
abbrev Plane := Vec2 × Rat

def dot (a x : Vec2) : Rat := a.1*x.1+a.2*x.2
def sub (x y : Vec2) : Vec2 := (x.1-y.1,x.2-y.2)
def det (x y : Vec2) : Rat := x.1*y.2-x.2*y.1
def slack (p : Point) (h : Plane) : Rat := dot h.1 p.1 + h.2 - p.2

def Near (delta : Rat) (p : Point) (h : Plane) : Prop :=
  0 ≤ slack p h ∧ slack p h ≤ delta

def Below (p : Point) (h : Plane) : Prop := 0 ≤ slack p h

def Opposite (delta : Rat) (p : Point) (h : Plane) : Prop := slack p h ≤ delta

theorem near_eq_opposite (delta : Rat) (p : Point) (h : Plane)
    (hb : Below p h) : Near delta p h ↔ Opposite delta p h := by
  unfold Near Opposite Below at *
  exact ⟨And.right, fun hh => ⟨hb,hh⟩⟩

/-- The four slack values cancel both intercepts and point heights. -/
theorem mixed_difference (p p0 : Point) (h h0 : Plane) :
    dot (sub h.1 h0.1) (sub p.1 p0.1) =
      slack p h - slack p0 h - slack p h0 + slack p0 h0 := by
  simp only [slack, dot, sub]
  grind

theorem mixed_bound (delta : Rat) (p p0 : Point) (h h0 : Plane)
    (h11 : Near delta p h) (h10 : Near delta p0 h)
    (h01 : Near delta p h0) (h00 : Near delta p0 h0) :
    -2*delta ≤ dot (sub h.1 h0.1) (sub p.1 p0.1) ∧
      dot (sub h.1 h0.1) (sub p.1 p0.1) ≤ 2*delta := by
  rw [mixed_difference]
  unfold Near at *
  constructor <;> grind

/-- Division-free Cramer's rule, columns x,y. -/
theorem cramer_identity (x y z : Vec2) :
    det x y*z.1 = det z y*x.1 + det x z*y.1 ∧
    det x y*z.2 = det z y*x.2 + det x z*y.2 := by
  unfold det
  constructor <;> grind

/-- Division-free Cramer's rule for the dual parallelogram of slopes. -/
theorem dual_cramer (x y a : Vec2) :
    det x y*a.1 = dot a x*y.2 - dot a y*x.2 ∧
    det x y*a.2 = x.1*dot a y-y.1*dot a x := by
  unfold det dot
  constructor <;> grind

theorem determinant_scaled (x y : Vec2) (u v : Rat) :
    det (u*x.1,u*x.2) (v*y.1,v*y.2) = u*v*det x y := by
  unfold det
  grind

/-- Area determinant of the inverse dual matrix, with division cleared. -/
theorem dual_area (x y : Vec2) :
    det (y.2,-y.1) (-x.2,x.1) = det x y := by
  unfold det
  grind

/-- Product of enclosing volumes: P-volume=4Dδ, Q-volume=16δ³/D.
This formulation uses Q-volume times D, avoiding division. -/
theorem volume_product (D delta vP vQ : Rat) (hD : 0 < D)
    (hP : vP=4*D*delta) (hQ : vQ*D=16*delta^3) :
    vP*vQ=64*delta^4 := by
  have h : (vP*vQ-64*delta^4)*D=0 := by grind
  have hn : D ≠ 0 := by grind
  have hp := Rat.mul_eq_zero.mp h
  rcases hp with hz | hz
  · grind
  · exact False.elim (hn hz)

/-- If the product is at most the square of a threshold, one volume is small. -/
theorem one_small (vP vQ T : Rat) (hT : 0 ≤ T)
    (h : vP*vQ ≤ T*T) : vP ≤ T ∨ vQ ≤ T := by
  by_cases hp : vP ≤ T
  · exact Or.inl hp
  · by_cases hq : vQ ≤ T
    · exact Or.inr hq
    · exfalso
      have hp0 : 0 < vP := by grind
      have hq0 : 0 < vQ := by grind
      have h1 := Rat.mul_lt_mul_of_pos_right (show T < vP by grind) hq0
      have h2 := Rat.mul_le_mul_of_nonneg_left (show T ≤ vQ by grind) hT
      grind

theorem thin_slab_one_small (D delta vP vQ : Rat) (hD : 0 < D) (hdelta : 0 ≤ delta)
    (hP : vP=4*D*delta) (hQ : vQ*D=16*delta^3) :
    vP ≤ 8*delta^2 ∨ vQ ≤ 8*delta^2 := by
  apply one_small vP vQ (8*delta^2)
  · exact Rat.mul_nonneg (by decide +kernel) ((Rat.pow_nonneg hdelta))
  · rw [volume_product D delta vP vQ hD hP hQ]
    grind

/-- Algebraic incidence restriction: inside an all-below rectangle the
opposite shifted halfspace graph is exactly the one-sided slab graph. -/
theorem rectangle_graph_eq (delta : Rat) (ps : List Point) (hs : List Plane)
    (hb : ∀ p ∈ ps, ∀ h ∈ hs, Below p h) :
    ∀ p ∈ ps, ∀ h ∈ hs, Near delta p h ↔ Opposite delta p h := by
  intro p hp h hh
  exact near_eq_opposite delta p h (hb p hp h hh)

/-- Combining the two disjoint cross-color rectangles of a biclique. -/
theorem combine_cross_caps (ap aq bp bq w1 w2 C : Nat)
    (h1 : w1 ≤ C*(ap+bq)) (h2 : w2 ≤ C*(bp+aq)) :
    w1+w2 ≤ C*((ap+aq)+(bp+bq)) := by
  rw [Nat.mul_add,Nat.mul_add,Nat.mul_add]
  rw [Nat.mul_add] at h1 h2
  omega

#print axioms near_eq_opposite
#print axioms mixed_difference
#print axioms mixed_bound
#print axioms cramer_identity
#print axioms dual_cramer
#print axioms determinant_scaled
#print axioms dual_area
#print axioms volume_product
#print axioms one_small
#print axioms thin_slab_one_small
#print axioms rectangle_graph_eq
#print axioms combine_cross_caps
end HigherDimensionalSlabsAgent80
