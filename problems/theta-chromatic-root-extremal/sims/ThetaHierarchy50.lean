import Std
open Lean.Grind Std
namespace ThetaHierarchy50
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {R : Type u} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem div_le_cross (a b d : R) (hd : 0<d) : a/d ≤ b ↔ a ≤ b*d := by
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd,Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem le_div_cross (a b d : R) (hd : 0<d) : a≤b/d ↔ a*d≤b := by
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd,Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem div_lt_cross (a b d : R) (hd : 0<d) : a/d<b ↔ a<b*d := by
  rw [← Field.IsOrdered.mul_lt_mul_iff_of_pos_right hd,Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem lt_div_cross (a b d : R) (hd : 0<d) : a<b/d ↔ a*d<b := by
  rw [← Field.IsOrdered.mul_lt_mul_iff_of_pos_right hd,Field.div_mul_cancel (Preorder.ne_of_gt hd)]

-- A common exact geometric-series estimate, with an explicit positive denominator.
theorem geom (a p : R) (ha : 0≤a) (hp : 0≤p) (hp1 : 10*p≤1) :
    a*p/(1-p)≤(10*a*p)/9 := by
  have hd : 0<1-p := by grind
  have hx : 0≤a*p := OrderedRing.mul_nonneg ha hp
  have h9 : (0:R)<9 := by grind
  apply (div_le_cross _ _ _ hd).2
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right h9).1
  have h := Field.div_mul_cancel (x:=10*a*p) (y:=(9:R)) (by grind)
  have he : 0≤a*p*(1-10*p) := OrderedRing.mul_nonneg hx (by grind)
  grind

-- The coefficient a*r^a/(1-r^a) decreases: one step suffices for all exponents.
theorem phase_step (r a p : R) (hr : 0≤r) (hr1 : 10*r≤1) (ha : 1≤a) (hp : 0≤p) (hp1 : p<1) :
    (a+1)*(p*r)/(1-p*r) ≤ a*p/(1-p) := by
  have hpr : p*r≤p := by
    have h := OrderedRing.mul_le_mul_of_nonneg_left (show r≤1 by grind) hp
    grind
  have hd : 0<1-p := by grind
  have hd' : 0<1-p*r := by grind
  have hcoef : (a+1)*r≤a := by
    have h := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤a+1 by grind)
    grind
  have hprod : (a+1)*(p*r)≤a*p := by
    have h := OrderedRing.mul_le_mul_of_nonneg_right hcoef hp
    grind
  have hA := Field.div_mul_cancel (x:=a*p) (Preorder.ne_of_gt hd)
  have hnon : 0≤a*p/(1-p) := by
    apply (le_div_cross _ _ _ hd).2
    have h := OrderedRing.mul_nonneg (a:=a) (b:=p) (by grind) hp
    grind
  apply (div_le_cross _ _ _ hd').2
  have h := OrderedRing.mul_le_mul_of_nonneg_left (show 1-p≤1-p*r by grind) hnon
  grind

-- Bound the first four relevant powers on 0<r≤1/10.
theorem power_bounds (r : R) (hr : 0<r) (hr1 : 10*r≤1) :
    0<r*r ∧ 0<r*r*r ∧ 0<r*r*r*r ∧ 0<r*r*r*r*r ∧
    10*(r*r)≤1 ∧ 10*(r*r*r)≤1 ∧ 10*(r*r*r*r)≤1 ∧ 10*(r*r*r*r*r)≤1 := by
  have hp2 := OrderedRing.mul_pos hr hr
  have hp3 := OrderedRing.mul_pos hp2 hr
  have hp4 := OrderedRing.mul_pos hp3 hr
  have hp5 := OrderedRing.mul_pos hp4 hr
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r by grind)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r*r by grind)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r*r*r by grind)
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r*r*r*r by grind)
  grind

-- For every r in the small sector, these rational bounds suffice for
-- real-log tails and angular tails, uniformly in path length by phase_step.
theorem small_tail_bounds (r : R) (hr : 0<r) (hr1 : 10*r≤1) :
    r*r/(1-r*r)+r*r*r/(1-r*r*r)≤2*r*r ∧
    r*r*r/(1-r*r*r)+r*r*r*r/(1-r*r*r*r)≤2*r*r*r ∧
    r*r*r*r/(1-r*r*r*r)+r*r*r*r*r/(1-r*r*r*r*r)<r*r*r/3 ∧
    4*(r*r*r*r)/(1-r*r*r*r)+5*(r*r*r*r*r)/(1-r*r*r*r*r)<r*r*r ∧
    3*(r*r*r)/(1-r*r*r)+4*(r*r*r*r)/(1-r*r*r*r)<r ∧
    2*(r*r)/(1-r*r)+3*(r*r*r)/(1-r*r*r)≤3*r*r := by
  obtain ⟨hp2,hp3,hp4,hp5,h2,h3,h4,h5⟩ := power_bounds r hr hr1
  have g2 := geom (1:R) (r*r) (by grind) (by grind) h2
  have g3 := geom (1:R) (r*r*r) (by grind) (by grind) h3
  have g4 := geom (1:R) (r*r*r*r) (by grind) (by grind) h4
  have g5 := geom (1:R) (r*r*r*r*r) (by grind) (by grind) h5
  have g2' := geom (2:R) (r*r) (by grind) (by grind) h2
  have g3' := geom (3:R) (r*r*r) (by grind) (by grind) h3
  have g4' := geom (4:R) (r*r*r*r) (by grind) (by grind) h4
  have g5' := geom (5:R) (r*r*r*r*r) (by grind) (by grind) h5
  have hi9 : (9:R)*(9:R)⁻¹=1 := Field.mul_inv_cancel (by grind)
  have hi3 : (3:R)*(3:R)⁻¹=1 := Field.mul_inv_cancel (by grind)
  have h32 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r*r by grind)
  have h43 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r*r*r by grind)
  have h54 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r*r*r*r by grind)
  have h21 := OrderedRing.mul_le_mul_of_nonneg_left hr1 (show 0≤r by grind)
  -- Multiply each bound by a positive constant to avoid nonlinear division.
  have g2b := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g2
  have g3b := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g3
  have g4b := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g4
  have g5b := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g5
  have g2c := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g2'
  have g3c := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g3'
  have g4c := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g4'
  have g5c := (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).2 g5'
  rw [Field.div_mul_cancel (by grind)] at g2b g3b g4b g5b g2c g3c g4c g5c
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).1
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).1
    grind
  · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right (show (0:R)<9 by grind)).1
    have h : (r*r*r/3)*9=3*(r*r*r) := by grind
    rw [h]; grind
  · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right (show (0:R)<9 by grind)).1
    grind
  · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right (show (0:R)<9 by grind)).1
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<9 by grind)).1
    grind

-- Lower estimates for the real and imaginary parts of F_4 in the sector.
theorem lower_bounds (r : R) (hr : 0<r) (hr1 : 10*r≤1) :
    r*r*r/3 ≤ (r*r*r)/(2*(1+r*r*r)) ∧
    r*r*r < 2*(r*r*r)/((1+r*r*r)*(1+r*r*r)) := by
  obtain ⟨hp2,hp3,hp4,hp5,h2,h3,h4,h5⟩ := power_bounds r hr hr1
  have hd : 0<2*(1+r*r*r) := by grind
  have hdp : 0<(1+r*r*r)*(1+r*r*r) := OrderedRing.mul_pos (by grind) (by grind)
  have h3n : 0≤r*r*r*(1-10*(r*r*r)) := OrderedRing.mul_nonneg (by grind) (by grind)
  have h6 : 10*((r*r*r)*(r*r*r))≤r*r*r := by grind
  have h7 : (1+r*r*r)*(1+r*r*r)<2 := by grind
  have h := OrderedRing.mul_lt_mul_of_pos_left h7 hp3
  constructor
  · apply (le_div_cross _ _ _ hd).2
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show (0:R)<3 by grind)).1
    have h3div := Field.div_mul_cancel (x:=r*r*r) (y:=(3:R)) (by grind)
    grind
  · apply (lt_div_cross _ _ _ hdp).2
    grind

-- Sector monotonicity of the real parts of x*F'_4, and dominance over
-- the tail bounds from longer paths. Here c represents cos(a theta).
theorem derivative_sign (p c s : R) (hp : 0<p) (hp1 : 10*p≤1) (hc : 2*c≥1) (hs : 0≤s) :
    0<p*c+p*p ∧ 0<p*c-p*p ∧ 0≤p*s := by
  have h1 := OrderedRing.mul_pos hp (show 0<c by grind)
  have h2 := OrderedRing.mul_pos hp (show 0<c-p by grind)
  have h3 := OrderedRing.mul_pos hp hp
  exact ⟨by grind,by grind,OrderedRing.mul_nonneg (by grind) hs⟩

#print axioms geom
#print axioms phase_step
#print axioms small_tail_bounds
#print axioms lower_bounds
#print axioms derivative_sign
end ThetaHierarchy50
