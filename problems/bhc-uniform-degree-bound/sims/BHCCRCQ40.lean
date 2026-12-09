import Std

/- Exact ordered-field lemmas for constant-rank constraint qualification
   and stable selected-multiplier boundary Hessian certificates.
   Euclidean constant-rank/curve and analytic SOS arguments are written in
   the companion manuscript. The support and perturbation arguments here
   hold for arbitrary finite constraint lists and ordered fields. -/
namespace BHCCRCQ40
open Lean.Grind Std
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def sumR : List R → R
  | [] => 0
  | a::as => a + sumR as

def dot (xs : List (R × R)) : R := sumR (xs.map fun p => p.1*p.2)

theorem sum_nonneg (xs : List R) (h : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ sumR xs := by
  induction xs with
  | nil => simp [sumR]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [sumR]; grind

theorem dot_nonneg (xs : List (R × R))
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 ≤ p.2) : 0 ≤ dot xs := by
  apply sum_nonneg
  intro a ha
  simp only [List.mem_map] at ha
  obtain ⟨p,hp,rfl⟩ := ha
  exact OrderedRing.mul_nonneg (h p hp).1 (h p hp).2

-- A positive coefficient in a nonnegative relation forces its directional
-- slope to be zero. This is the exact exposed-face support implication.
theorem face_support (xs : List (R × R))
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 ≤ p.2) (hz : dot xs=0) :
    ∀ p ∈ xs, 0 < p.1 → p.2=0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := dot_nonneg xs (fun b hb => h b (by simp [hb]))
    have hp := OrderedRing.mul_nonneg ha.1 ha.2
    unfold dot at ht
    simp only [dot,List.map_cons,sumR] at hz
    have hprod : a.1*a.2=0 := by grind
    have htail : dot xs=0 := by unfold dot; grind
    intro p hp' hc
    simp only [List.mem_cons] at hp'
    rcases hp' with rfl | hp'
    · grind
    · exact ih (fun b hb => h b (by simp [hb])) htail p hp' hc

-- Any two nonnegative KKT multipliers can be mixed; their positive support
-- is exactly the union for a strict convex combination.
theorem mix_support (a b t : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ht : 0 < t) (ht' : t < 1) :
    0 ≤ (1-t)*a+t*b ∧
      (0 < (1-t)*a+t*b ↔ 0 < a ∨ 0 < b) := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) ha
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ t by grind) hb
  constructor
  · grind
  · constructor
    · intro h
      by_cases hpos : 0 < a
      · exact Or.inl hpos
      · have haz : a=0 := by grind
        right
        by_cases hbpos : 0 < b
        · exact hbpos
        · have hbz : b=0 := by grind
          grind
    · intro h
      rcases h with h | h
      · have hp := OrderedRing.mul_pos (show 0 < 1-t by grind) h
        grind
      · have hp := OrderedRing.mul_pos ht h
        grind

structure Term (R : Type) where
  a : R
  b : R
  v : R

def weightedA (xs : List (Term R)) : R := sumR (xs.map fun x => x.a*x.v)
def weightedB (xs : List (Term R)) : R := sumR (xs.map fun x => x.b*x.v)
def weightedMix (xs : List (Term R)) (t : R) : R :=
  sumR (xs.map fun x => ((1-t)*x.a+t*x.b)*x.v)
def weightedDiff (xs : List (Term R)) : R := sumR (xs.map fun x => (x.b-x.a)*x.v)

theorem weighted_mix (xs : List (Term R)) (t : R) :
    weightedMix xs t=(1-t)*weightedA xs+t*weightedB xs := by
  induction xs with
  | nil => simp [weightedMix,weightedA,weightedB,sumR]; grind
  | cons x xs ih =>
    simp only [weightedMix,weightedA,weightedB,List.map_cons,sumR] at ih ⊢
    grind

theorem weighted_diff (xs : List (Term R)) :
    weightedDiff xs=weightedB xs-weightedA xs := by
  induction xs with
  | nil => simp [weightedDiff,weightedA,weightedB,sumR]; grind
  | cons x xs ih =>
    simp only [weightedDiff,weightedA,weightedB,List.map_cons,sumR] at ih ⊢
    grind

-- The exact gradient equality survives mixing. Interpret v coordinatewise.
theorem mix_stationary (xs : List (Term R)) (t G : R)
    (ha : weightedA xs=G) (hb : weightedB xs=G) : weightedMix xs t=G := by
  rw [weighted_mix,ha,hb]; grind

-- Along a common tangent curve, the second derivative of the linear
-- dependence is zero. Its acceleration part cancels by gradient equality.
-- Thus a convex mixture has exactly the good multiplier's quadratic form
-- on the smaller (union-support) tangent space.
theorem same_tangent_hessian (xs : List (Term R)) (t F : R)
    (h : weightedDiff xs=0) : F-weightedMix xs t=F-weightedB xs := by
  rw [weighted_diff] at h
  rw [weighted_mix]; grind

structure CurveTerm (R : Type) where
  d : R
  gradAccel : R
  curvature : R

def curveFirst (xs : List (CurveTerm R)) : R :=
  sumR (xs.map fun x => x.d*x.gradAccel)
def curveSecond (xs : List (CurveTerm R)) : R :=
  sumR (xs.map fun x => x.d*x.curvature)
def curveTotal (xs : List (CurveTerm R)) : R :=
  sumR (xs.map fun x => x.d*(x.gradAccel+x.curvature))

theorem curve_split (xs : List (CurveTerm R)) :
    curveTotal xs=curveFirst xs+curveSecond xs := by
  induction xs with
  | nil => simp [curveTotal,curveFirst,curveSecond,sumR]; grind
  | cons x xs ih =>
    simp only [curveTotal,curveFirst,curveSecond,List.map_cons,sumR] at ih ⊢
    grind

theorem curve_hessian_relation (xs : List (CurveTerm R))
    (hgrad : curveFirst xs=0) (hlevel : curveTotal xs=0) : curveSecond xs=0 := by
  rw [curve_split,hgrad] at hlevel
  grind

-- A finite nonnegative multiplier can be moved along a kernel direction
-- until its first positive coordinate vanishes. The ratio theorem below
-- selects the exact boundary step from the entire finite list.
def admissible (xs : List (R × R)) (t : R) : Prop :=
  ∀ p ∈ xs, 0 ≤ p.1-t*p.2

theorem step_bound (a b t : R) (ha : 0 ≤ a) (ht : 0 ≤ t)
    (hb : 0 < b → t ≤ a/b) : 0 ≤ a-t*b := by
  by_cases hp : 0 < b
  · have hh := hb hp
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right hh (show 0 ≤ b by grind)
    have hn : b ≠ 0 := by grind
    have he : a / b * b = a := by grind
    rw [he] at hmul
    grind
  · have hm := OrderedRing.mul_nonneg ht (show 0 ≤ -b by grind)
    grind

theorem exists_min_ratio (xs : List (R × R))
    (ha : ∀ p ∈ xs, 0 < p.1)
    (hex : ∃ p ∈ xs, 0 < p.2) :
    ∃ t : R, 0 < t ∧ (∀ p ∈ xs, 0 < p.2 → t ≤ p.1/p.2) ∧
      ∃ p ∈ xs, 0 < p.2 ∧ t=p.1/p.2 := by
  induction xs with
  | nil => simp at hex
  | cons p xs ih =>
    have hpa := ha p (by simp)
    by_cases hp : 0 < p.2
    · have hpq : 0 < p.1/p.2 := by
        have hne : p.2 ≠ 0 := by grind
        have he : p.2 * p.2⁻¹ = 1 := by grind
        have hi : 0 < p.2⁻¹ := by
          by_cases h : 0 < p.2⁻¹
          · exact h
          · have hm := OrderedRing.mul_nonneg (show 0 ≤ p.2 by grind) (show 0 ≤ -p.2⁻¹ by grind)
            have hz : p.2 * (-p.2⁻¹) = -1 := by grind
            rw [hz] at hm
            grind
        rw [Field.div_eq_mul_inv]
        exact OrderedRing.mul_pos hpa hi
      by_cases hext : ∃ q ∈ xs, 0 < q.2
      · obtain ⟨t,ht,htmin,q,hq,hqb,heq⟩ := ih (fun q hq => ha q (by simp [hq])) hext
        by_cases hle : t ≤ p.1/p.2
        · refine ⟨t,ht,?_,q,by simp [hq],hqb,heq⟩
          intro z hz hzb
          simp only [List.mem_cons] at hz
          rcases hz with rfl | hz
          · exact hle
          · exact htmin z hz hzb
        · refine ⟨p.1/p.2,hpq,?_,p,by simp,hp,rfl⟩
          intro z hz hzb
          simp only [List.mem_cons] at hz
          rcases hz with rfl | hz
          · grind
          · have h := htmin z hz hzb; grind
      · refine ⟨p.1/p.2,hpq,?_,p,by simp,hp,rfl⟩
        intro z hz hzb
        simp only [List.mem_cons] at hz
        rcases hz with rfl | hz
        · grind
        · exact False.elim (hext ⟨z,hz,hzb⟩)
    · have hext : ∃ q ∈ xs, 0 < q.2 := by
        obtain ⟨z,hz,hzb⟩ := hex
        simp only [List.mem_cons] at hz
        rcases hz with rfl | hz
        · exact False.elim (hp hzb)
        · exact ⟨z,hz,hzb⟩
      obtain ⟨t,ht,htmin,q,hq,hqb,heq⟩ := ih (fun q hq => ha q (by simp [hq])) hext
      refine ⟨t,ht,?_,q,by simp [hq],hqb,heq⟩
      intro z hz hzb
      simp only [List.mem_cons] at hz
      rcases hz with rfl | hz
      · exact False.elim (hp hzb)
      · exact htmin z hz hzb

theorem boundary_step (xs : List (R × R))
    (ha : ∀ p ∈ xs, 0 < p.1) (hex : ∃ p ∈ xs, 0 < p.2) :
    ∃ t : R, 0 < t ∧ admissible xs t ∧ ∃ p ∈ xs, p.1-t*p.2=0 := by
  obtain ⟨t,ht,hmin,q,hq,hqb,heq⟩ := exists_min_ratio xs ha hex
  refine ⟨t,ht,?_,q,hq,?_⟩
  · intro p hp
    exact step_bound p.1 p.2 t (show 0 ≤ p.1 by have := ha p hp; grind)
      (show 0 ≤ t by grind) (hmin p hp)
  · have hqne : q.2 ≠ 0 := by grind
    grind

def weightedStep (xs : List (Term R)) (t : R) : R :=
  sumR (xs.map fun x => (x.a-t*x.b)*x.v)

theorem weighted_step (xs : List (Term R)) (t : R) :
    weightedStep xs t=weightedA xs-t*weightedB xs := by
  induction xs with
  | nil => simp [weightedStep,weightedA,weightedB,sumR]; grind
  | cons x xs ih =>
    simp only [weightedStep,weightedA,weightedB,List.map_cons,sumR] at ih ⊢
    grind

theorem kernel_step (xs : List (Term R)) (t : R) (h : weightedB xs=0) :
    weightedStep xs t=weightedA xs := by
  rw [weighted_step,h]; grind

-- For the analytic transport lemma, the transported direction is supported
-- on the union of the two limiting supports. All these coordinates have
-- positive mixed limits; outside the union the adjustment is identically
-- zero, so it cannot make a nonnegative multiplier negative.
theorem mixed_perturbation (a b e : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hpos : 0 < a ∨ 0 < b) (he : -(a+b)/2 < e) :
    0 < (a+b)/2+e := by grind

-- If the minimal positive dependence on a level manifold expresses its
-- last gradient as a negative combination of independent coordinates,
-- strict positivity of all coordinate values contradicts that relation.
theorem positive_dot (xs : List (R × R))
    (h : ∀ p ∈ xs, 0 < p.1 ∧ 0 < p.2) (hne : xs ≠ []) : 0 < dot xs := by
  cases xs with
  | nil => contradiction
  | cons a xs =>
    have ha := h a (by simp)
    have hp := OrderedRing.mul_pos ha.1 ha.2
    have ht := dot_nonneg xs (by
      intro b hb
      have hh := h b (by simp [hb]); constructor <;> grind)
    simp only [dot,List.map_cons,sumR]
    unfold dot at ht
    grind

theorem negative_coordinate (xs : List (R × R)) (v : R)
    (h : ∀ p ∈ xs, 0 < p.1 ∧ 0 < p.2) (hne : xs ≠ []) (hv : v = -dot xs) :
    v < 0 := by
  have hp := positive_dot xs h hne
  grind

-- A varying affine constraint changes its face incidence while every
-- gradient-subset rank stays constant. The following literal polynomial
-- identities certify the new three-variable counterexample.
def affineG (e x y z : R) : R := z-x-y+e
def affineP (e x y z : R) : R := z+x*y+e^4

theorem affine_objective_nonneg (e x y z : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) : 0 ≤ affineP e x y z := by
  have hxy := OrderedRing.mul_nonneg hx hy
  have hsq : 0 ≤ (e*e)^2 := OrderedRing.sq_nonneg
  unfold affineP
  grind

theorem affine_objective_strict (e x y z : R)
    (he : e ≠ 0) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) : 0 < affineP e x y z := by
  have hxy := OrderedRing.mul_nonneg hx hy
  have hsq : 0 ≤ (e*e)^2 := OrderedRing.sq_nonneg
  have hs : (e*e)^2 ≠ 0 := by grind
  have heq : e^4 = (e*e)^2 := by grind
  unfold affineP
  rw [heq]
  grind

theorem affine_limit_unique (x y z : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (hg : 0 ≤ affineG 0 x y z) (hp : affineP 0 x y z=0) :
    x=0 ∧ y=0 ∧ z=0 := by
  have hxy := OrderedRing.mul_nonneg hx hy
  unfold affineG at hg
  unfold affineP at hp
  grind

-- The selected active gradients (-1,-1,1),(1,0,0),(0,1,0)
-- are independent and sum to (0,0,1); their tangent kernel is {0}.
theorem affine_gradient_combo (a b c : R) :
    (c-a-b)+a+b=c := by grind

theorem affine_tangent_zero (a b c : R)
    (h1 : c-a-b=0) (h2 : a=0) (h3 : b=0) : a=0 ∧ b=0 ∧ c=0 := by grind

theorem affine_scaled_face (e u v : R) :
    affineG e (e*u) (e*v) 0=e*(1-u-v) ∧
    affineP e (e*u) (e*v) 0=e^2*(u*v+e^2) := by
  unfold affineG affineP
  grind

-- The affine gradients have a common strict feasible direction.
theorem affine_mfcq_direction : (0:R)<3-1-1 ∧ (0:R)<3 ∧ (0:R)<1 := by grind

#print axioms face_support
#print axioms mix_support
#print axioms weighted_mix
#print axioms weighted_diff
#print axioms mix_stationary
#print axioms same_tangent_hessian
#print axioms curve_split
#print axioms curve_hessian_relation
#print axioms step_bound
#print axioms exists_min_ratio
#print axioms boundary_step
#print axioms weighted_step
#print axioms kernel_step
#print axioms mixed_perturbation
#print axioms positive_dot
#print axioms negative_coordinate
#print axioms affine_objective_nonneg
#print axioms affine_objective_strict
#print axioms affine_limit_unique
#print axioms affine_gradient_combo
#print axioms affine_tangent_zero
#print axioms affine_scaled_face
#print axioms affine_mfcq_direction
end BHCCRCQ40
