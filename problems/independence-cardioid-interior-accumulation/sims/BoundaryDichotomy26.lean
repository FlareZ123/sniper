import Std
set_option warningAsError true
open Lean.Grind
namespace BoundaryDichotomy26

-- A metric-neighborhood formulation of the topological consequence.
-- No analytic or density theorem is asserted by these abstract lemmas.
variable {X : Type}
def Locally (dist : X → X → Rat) (P : X → Prop) (x : X) : Prop :=
  ∃ r : Rat, 0 < r ∧ ∀ y, dist x y < r → P y

def Adheres (dist : X → X → Rat) (P : X → Prop) (x : X) : Prop :=
  ∀ r : Rat, 0 < r → ∃ y, dist x y < r ∧ P y

def Boundary (dist : X → X → Rat) (P : X → Prop) (x : X) : Prop :=
  Adheres dist P x ∧ Adheres dist (fun y => ¬ P y) x

theorem not_adheres_iff_locally_not (dist : X → X → Rat) (P : X → Prop) (x : X) :
    ¬ Adheres dist P x ↔ Locally dist (fun y => ¬ P y) x := by
  classical
  unfold Adheres Locally
  constructor
  · intro hn
    apply Classical.byContradiction
    intro h
    apply hn
    intro r hr
    apply Classical.byContradiction
    intro h'
    apply h
    refine ⟨r, hr, ?_⟩
    intro y hy hp
    exact h' ⟨y, hy, hp⟩
  · intro ⟨r, hr, hp⟩ had
    obtain ⟨y, hy, hyP⟩ := had r hr
    exact hp y hy hyP

theorem open_boundary (dist : X → X → Rat) (P : X → Prop)
    (hself : ∀ x, dist x x = 0) (hopen : ∀ x, P x → Locally dist P x) (x : X) :
    Boundary dist P x ↔ Adheres dist P x ∧ ¬ P x := by
  constructor
  · intro ⟨ha, hb⟩
    refine ⟨ha, ?_⟩
    intro hp
    obtain ⟨r, hr, hP⟩ := hopen x hp
    obtain ⟨y, hy, hn⟩ := hb r hr
    exact hn (hP y hy)
  · intro ⟨ha, hp⟩
    refine ⟨ha, ?_⟩
    intro r hr
    exact ⟨x, by simpa [hself x] using hr, hp⟩

theorem bounded_active_iff_boundary (dist : X → X → Rat) (Dense Active Bounded : X → Prop)
    (hself : ∀ x, dist x x = 0) (hopen : ∀ x, Dense x → Locally dist Dense x)
    (hactive : ∀ x, Active x ↔ Adheres dist Dense x)
    (hdichotomy : ∀ x, Bounded x ↔ ¬ Dense x) (x : X) :
    Active x ∧ Bounded x ↔ Boundary dist Dense x := by
  rw [hactive x, hdichotomy x, open_boundary dist Dense hself hopen x]

theorem locally_bounded_iff_passive (dist : X → X → Rat) (Dense Active Bounded : X → Prop)
    (hactive : ∀ x, Active x ↔ Adheres dist Dense x)
    (hdichotomy : ∀ x, Bounded x ↔ ¬ Dense x) (x : X) :
    Locally dist Bounded x ↔ ¬ Active x := by
  rw [hactive x, not_adheres_iff_locally_not]
  unfold Locally
  constructor <;> intro ⟨r, hr, h⟩ <;> refine ⟨r, hr, ?_⟩ <;> intro y hy
  · exact (hdichotomy y).mp (h y hy)
  · exact (hdichotomy y).mpr (h y hy)

theorem boundary_has_dense_arbitrarily_close (dist : X → X → Rat) (Dense : X → Prop)
    (x : X) (h : Boundary dist Dense x) :
    ∀ r : Rat, 0 < r → ∃ y, dist x y < r ∧ Dense y := h.1

-- Exact real-coordinate radial projection identity, applicable to unit directions.
variable {F : Type} [Field F]
theorem radial_identity (r s ux uy vx vy : F)
    (hu : ux*ux + uy*uy = 1) (hv : vx*vx + vy*vy = 1) :
    (r*ux-s*vx)*(r*ux-s*vx)+(r*uy-s*vy)*(r*uy-s*vy) =
      (r-s)*(r-s)+r*s*((ux-vx)*(ux-vx)+(uy-vy)*(uy-vy)) := by
  grind

variable [LE F] [LT F] [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F]

private theorem sq_nonneg (x : F) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact OrderedRing.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := OrderedRing.mul_nonneg hn hn
    have he : (-x)*(-x) = x*x := by grind
    rw [he] at hh
    exact hh

theorem radial_metric_lower (a r s ux uy vx vy : F)
    (ha : 0 ≤ a) (hr : a ≤ r) (hs : a ≤ s)
    (hu : ux*ux + uy*uy = 1) (hv : vx*vx + vy*vy = 1) :
    a*a*((ux-vx)*(ux-vx)+(uy-vy)*(uy-vy)) ≤
      (r*ux-s*vx)*(r*ux-s*vx)+(r*uy-s*vy)*(r*uy-s*vy) := by
  have hr0 : 0 ≤ r := by grind
  have hs0 : 0 ≤ s := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hr ha
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hs hr0
  have h3 : a*a ≤ r*s := by grind
  have h4a := sq_nonneg (ux-vx)
  have h4b := sq_nonneg (uy-vy)
  have h4 : 0 ≤ (ux-vx)*(ux-vx)+(uy-vy)*(uy-vy) := by grind
  have h5 := OrderedRing.mul_le_mul_of_nonneg_right h3 h4
  have h6 := sq_nonneg (r-s)
  rw [radial_identity r s ux uy vx vy hu hv]
  grind

-- At the Shearer disk's tangent point -r, the minimum denominator is unique.
theorem unique_disk_minimum (r x y : F) (hr : r < 1) (hx : -r ≤ x) :
    (1-r)*(1-r) ≤ (1+x)*(1+x)+y*y := by
  have h0 : 0 ≤ 1-r := by grind
  have h1 : 0 ≤ 1+x := by grind
  have h2 : 1-r ≤ 1+x := by grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h2 h0
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 h1
  have h5 := sq_nonneg y
  grind

theorem unique_disk_equality (r x y : F) (hr : r < 1) (hx : -r ≤ x)
    (heq : (1-r)*(1-r) = (1+x)*(1+x)+y*y) : x = -r ∧ y = 0 := by
  have h0 : 0 < 1-r := by grind
  have h1 : 0 ≤ 1+x := by grind
  have h2 : 1-r ≤ 1+x := by grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h2 (show 0 ≤ 1-r by grind)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 h1
  have h5 := sq_nonneg y
  have he : (1+x)*(1+x) = (1-r)*(1-r) := by grind
  have hx' : x = -r := by
    apply Classical.byContradiction
    intro hn
    have ht : 1-r < 1+x := by grind
    have hh := OrderedRing.mul_lt_mul_of_pos_right ht h0
    grind
  refine ⟨hx', ?_⟩
  have hy : y*y = 0 := by grind
  by_cases hp : 0 < y
  · have hpos := OrderedRing.mul_pos hp hp
    grind
  · by_cases hn : y < 0
    · have hneg : 0 < -y := by grind
      have hpos := OrderedRing.mul_pos hneg hneg
      grind
    · grind

-- Strengthened two-unary block budget: a half-height fall exceeding A
-- absorbs the single unpaired unary even when the unary count is odd.
theorem two_block_budget (A U b T H : F) (hA : 0 ≤ A)
    (hU : U ≤ 2*b+1) (hH : A < H) (hT : T+H ≤ A*U) : T < 2*A*b := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left hU hA
  grind

theorem pair_upper (u : Nat) : u ≤ 2*(u/2)+1 := by omega

#print axioms not_adheres_iff_locally_not
#print axioms open_boundary
#print axioms bounded_active_iff_boundary
#print axioms locally_bounded_iff_passive
#print axioms boundary_has_dense_arbitrarily_close
#print axioms radial_identity
#print axioms radial_metric_lower
#print axioms unique_disk_minimum
#print axioms unique_disk_equality
#print axioms two_block_budget
#print axioms pair_upper
end BoundaryDichotomy26
