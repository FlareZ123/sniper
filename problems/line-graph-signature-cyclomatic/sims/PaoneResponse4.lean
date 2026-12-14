import Lean

/-! Independent all-parameter scalar congruence and bridge-response check.
    No real spectral library is available in this Lean distribution.
    The signature of each diagonal or hyperbolic block and invariance under
    invertible congruence are used as explicit mathematical interpretations.
    These theorems check the exact field algebra and the entire response
    classification, including zero and active-null ports. -/
namespace PaoneResponse4
open Lean.Grind Std
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def sgn (x : R) : Int := if 0 < x then 1 else if x < 0 then -1 else 0

-- Completing squares in a 2-by-2 block, without dividing by the pivot.
-- The map (x,y) -> (a*x+b*y,y) is invertible when a != 0.
theorem schurPolynomial (a b c x y : R) :
    a*(a*x*x+2*b*x*y+c*y*y) = (a*x+b*y)*(a*x+b*y)+(a*c-b*b)*y*y := by
  grind

-- With a nonzero response, the two affected response directions have
-- diagonal a,b and coupling w*a*b. The Schur complement after a is
-- b*(1-w*w*a*b), as shown by this triangular substitution.
theorem bridgeCongruence (a b w x y : R) :
    a*x*x+2*w*a*b*x*y+b*y*y =
    a*(x+w*b*y)*(x+w*b*y)+b*(1-w*w*a*b)*y*y := by
  grind

-- Active-null coupled to an inactive response r gives a remaining
-- 2-by-2 form in the null direction and response direction. The
-- following invertible triangular transformation gives a hyperbolic
-- pair whenever the coupling coefficient c is nonzero.
theorem hyperbolicShift (c d x y : R) :
    2*c*x*y+d*y*y = (2*c*x+d*y)*y := by grind

-- The exact change for two inactive ports: old response signs cancel
-- except for the Schur pivot. This definition also returns zero when
-- either response is zero, matching the isotropic shear argument.
def inactiveDelta (a b w : R) : Int :=
  if a = 0 ∨ b = 0 then 0 else sgn (b*(1-w*w*a*b)) - sgn b

-- none denotes active-null; some r denotes inactive response r.
def delta (a b : Option R) (w : R) : Int :=
  match a, b with
  | none, none => 0
  | none, some r => -sgn r
  | some r, none => -sgn r
  | some r, some s => inactiveDelta r s w

private theorem sgn_zero : sgn (0 : R) = 0 := by unfold sgn; grind
private theorem sgn_pos {a : R} (ha : 0 < a) : sgn a = 1 := by unfold sgn; grind
private theorem sgn_neg {a : R} (ha : a < 0) : sgn a = -1 := by unfold sgn; grind
private theorem sgn_le_one (a : R) : sgn a ≤ 1 := by unfold sgn; split <;> (try split) <;> omega
private theorem sgn_ge_negone (a : R) : -1 ≤ sgn a := by unfold sgn; split <;> (try split) <;> omega
private theorem sgn_nonneg {a : R} (ha : 0 ≤ a) : 0 ≤ sgn a := by unfold sgn; grind
private theorem sgn_nonpos {a : R} (ha : a ≤ 0) : sgn a ≤ 0 := by unfold sgn; grind

theorem delta_le_two (a b : Option R) (w : R) : delta a b w ≤ 2 := by
  cases a with
  | none =>
    cases b with
    | none => simp [delta]
    | some b => simp only [delta]; have := sgn_ge_negone b; omega
  | some a =>
    cases b with
    | none => simp only [delta]; have := sgn_ge_negone a; omega
    | some b =>
      simp only [delta, inactiveDelta]
      split
      · omega
      · have h1 := sgn_le_one (b*(1-w*w*a*b)); have h2 := sgn_ge_negone b; omega

-- Opposite nonzero responses give no signature change.
theorem opposite_pos_neg (a b w : R) (ha : 0 < a) (hb : b < 0) :
    inactiveDelta a b w = 0 := by
  have h1 : a ≠ 0 := by grind
  have h2 : b ≠ 0 := by grind
  have h3 : 0 < 1-w*w*a*b := by
    have hsq : 0 ≤ w*w := by simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a:=w))
    have hwa : 0 ≤ w*w*a := OrderedRing.mul_nonneg hsq (Std.le_of_lt ha)
    have hp : w*w*a*b ≤ 0 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hwa (Std.le_of_lt hb)
    grind
  have h4 : b*(1-w*w*a*b) < 0 := OrderedRing.mul_neg_of_neg_of_pos hb h3
  simp [inactiveDelta,h1,h2,sgn_neg hb,sgn_neg h4]

theorem opposite_neg_pos (a b w : R) (ha : a < 0) (hb : 0 < b) :
    inactiveDelta a b w = 0 := by
  have h1 : a ≠ 0 := by grind
  have h2 : b ≠ 0 := by grind
  have h3 : 0 < 1-w*w*a*b := by
    have hsq : 0 ≤ w*w := by simpa [Semiring.pow_two] using (OrderedRing.sq_nonneg (a:=w))
    have hwa : w*w*a ≤ 0 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hsq (Std.le_of_lt ha)
    have hp : w*w*a*b ≤ 0 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg hwa (Std.le_of_lt hb)
    grind
  have h4 : 0 < b*(1-w*w*a*b) := OrderedRing.mul_pos hb h3
  simp [inactiveDelta,h1,h2,sgn_pos hb,sgn_pos h4]

-- A positive inactive response prevents a positive signature change.
theorem pos_right_nonincrease (a : Option R) (b w : R) (hb : 0 < b) :
    delta a (some b) w ≤ 0 := by
  cases a with
  | none => simp [delta,sgn_pos hb]
  | some a =>
    by_cases ha : a = 0 ∨ b = 0
    · simp [delta,inactiveDelta,ha]
    · simp only [delta,inactiveDelta,ite_eq_right ha,sgn_pos hb]
      have := sgn_le_one (b*(1-w*w*a*b)); omega

theorem pos_left_nonincrease (a : R) (b : Option R) (w : R) (ha : 0 < a) :
    delta (some a) b w ≤ 0 := by
  cases b with
  | none => simp [delta,sgn_pos ha]
  | some b =>
    by_cases hb0 : b = 0
    · simp [delta,inactiveDelta,hb0]
    by_cases hb : 0 < b
    · exact pos_right_nonincrease (some a) b w hb
    · have hbn : b < 0 := by grind
      simp [delta,opposite_pos_neg a b w ha hbn]

-- Both inactive responses positive and product large enough: at
-- least one signature unit is lost, including the zero determinant.
theorem positive_product (a b w : R) (ha : 0 < a) (hb : 0 < b)
    (hp : 1 ≤ w*w*a*b) : inactiveDelta a b w ≤ -1 := by
  have h1 : a ≠ 0 := by grind
  have h2 : b ≠ 0 := by grind
  have h3 : 1-w*w*a*b ≤ 0 := by grind
  have h4 : b*(1-w*w*a*b) ≤ 0 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos (Std.le_of_lt hb) h3
  simp only [inactiveDelta,h1,h2,false_or,ite_false,sgn_pos hb]
  have := sgn_nonpos h4; omega

-- Both inactive responses negative and product not above threshold:
-- at most one unit is gained, including determinant zero.
theorem negative_product (a b w : R) (ha : a < 0) (hb : b < 0)
    (hp : w*w*a*b ≤ 1) : inactiveDelta a b w ≤ 1 := by
  have h1 : a ≠ 0 := by grind
  have h2 : b ≠ 0 := by grind
  have h3 : 0 ≤ 1-w*w*a*b := by grind
  have h4 : b*(1-w*w*a*b) ≤ 0 := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (Std.le_of_lt hb) h3
  simp only [inactiveDelta,h1,h2,false_or,ite_false,sgn_neg hb]
  have := sgn_nonpos h4; omega


-- A low-slack component may be active-null or have nonnegative response.
def NonnegativePort (p : Option R) : Prop := match p with
  | none => True
  | some r => 0 ≤ r

def BoundedPort (p : Option R) : Prop := match p with
  | none => True
  | some r => -1 ≤ r

theorem nonnegative_left (a b : Option R) (w : R) (ha : NonnegativePort a) :
    delta a b w ≤ 1 := by
  cases a with
  | none => cases b with
    | none => simp [delta]
    | some b => simp only [delta]; have := sgn_ge_negone b; omega
  | some a =>
    change 0 ≤ a at ha
    by_cases hz : a = 0
    · subst a; cases b <;> simp [delta,inactiveDelta,sgn_zero]
    · have hp : 0 < a := by grind
      have := pos_left_nonincrease a b w hp; omega

theorem nonnegative_right (a b : Option R) (w : R) (hb : NonnegativePort b) :
    delta a b w ≤ 1 := by
  cases b with
  | none => cases a with
    | none => simp [delta]
    | some a => simp only [delta]; have := sgn_ge_negone a; omega
  | some b =>
    change 0 ≤ b at hb
    by_cases hz : b = 0
    · subst b; cases a <;> simp [delta,inactiveDelta,sgn_zero]
    · have hp : 0 < b := by grind
      have := pos_right_nonincrease a b w hp; omega

theorem both_nonnegative (a b : Option R) (w : R)
    (ha : NonnegativePort a) (hb : NonnegativePort b) : delta a b w ≤ 0 := by
  cases a with
  | none => cases b with
    | none => simp [delta]
    | some b =>
      change 0 ≤ b at hb
      simp only [delta]; have := sgn_nonneg hb; omega
  | some a =>
    change 0 ≤ a at ha
    by_cases hz : a=0
    · subst a; cases b <;> simp [delta,inactiveDelta,sgn_zero]
    · exact pos_left_nonincrease a b w (by grind)

theorem both_bounded_unit (a b : Option R)
    (ha : BoundedPort a) (hb : BoundedPort b) : delta a b (1:R) ≤ 1 := by
  by_cases hna : NonnegativePort a
  · exact nonnegative_left a b 1 hna
  by_cases hnb : NonnegativePort b
  · exact nonnegative_right a b 1 hnb
  cases a with
  | none => exact False.elim (hna trivial)
  | some a =>
    cases b with
    | none => exact False.elim (hnb trivial)
    | some b =>
      change ¬ 0 ≤ a at hna
      change ¬ 0 ≤ b at hnb
      change -1 ≤ a at ha
      change -1 ≤ b at hb
      have h1 : a*b ≤ (-1:R)*b := OrderedRing.mul_le_mul_of_nonpos_right ha (by grind)
      have h2 : (-1:R)*b ≤ (-1:R)*(-1) := OrderedRing.mul_le_mul_of_nonpos_left hb (by grind)
      have hprod : (1:R)*1*a*b ≤ 1 := by grind
      exact negative_product a b 1 (by grind) (by grind) hprod

-- Response information extracted by the strictly smaller graph tests.
-- At slack zero a leaf and a cherry exclude active-null and require rho>=1;
-- at slacks one and two the inactive lower bounds are 0 and -1.
def PortAdmissible (eta : Nat) (p : Option R) : Prop :=
  (eta=0 → ∃ r : R, p=some r ∧ 1 ≤ r) ∧
  (eta=1 → NonnegativePort p) ∧
  (eta=2 → BoundedPort p)

private theorem admissible_nonnegative (eta : Nat) (p : Option R)
    (h : PortAdmissible eta p) (he : eta ≤ 1) : NonnegativePort p := by
  by_cases hz : eta = 0
  · obtain ⟨r, hr, hp⟩ := h.1 hz
    rw [hr]
    change 0 ≤ r
    grind
  · exact h.2.1 (by omega)

private theorem one_zero_slack_left (a b : Option R) (w : R) (ea : Nat)
    (ha : PortAdmissible ea a) (he : ea=0) : delta a b w ≤ 0 := by
  obtain ⟨r, hr, hp⟩ := ha.1 he
  rw [hr]
  exact pos_left_nonincrease r b w (by grind)

private theorem one_zero_slack_right (a b : Option R) (w : R) (eb : Nat)
    (hb : PortAdmissible eb b) (he : eb=0) : delta a b w ≤ 0 := by
  obtain ⟨r, hr, hp⟩ := hb.1 he
  rw [hr]
  exact pos_right_nonincrease a r w (by grind)

private theorem zero_slack_pair (a b : Option R) (w : R) (hw : 1 ≤ w)
    (ha : PortAdmissible 0 a) (hb : PortAdmissible 0 b) : delta a b w ≤ -1 := by
  obtain ⟨r, hr, h1⟩ := ha.1 rfl
  obtain ⟨s, hs, h2⟩ := hb.1 rfl
  rw [hr,hs]
  change inactiveDelta r s w ≤ -1
  have hw0 : 0 ≤ w := by grind
  have hww : 1 ≤ w*w := by
    have h := OrderedRing.mul_le_mul_of_nonneg_right hw hw0
    grind
  have hww0 : 0 ≤ w*w := by grind
  have hwr : w*w ≤ w*w*r := by
    have h := OrderedRing.mul_le_mul_of_nonneg_left h1 hww0
    grind
  have hwr0 : 0 ≤ w*w*r := by grind
  have hwrs : w*w*r ≤ w*w*r*s := by
    have h := OrderedRing.mul_le_mul_of_nonneg_left h2 hwr0
    grind
  exact positive_product r s w (by grind) (by grind) (by grind)

private theorem small_slack (a b : Option R) (w : R) (ea eb : Nat)
    (ha : PortAdmissible ea a) (hb : PortAdmissible eb b)
    (h : ea+eb ≤ 2) : delta a b w ≤ 0 := by
  by_cases hza : ea=0
  · exact one_zero_slack_left a b w ea ha hza
  by_cases hzb : eb=0
  · exact one_zero_slack_right a b w eb hb hzb
  exact both_nonnegative a b w (ha.2.1 (by omega)) (hb.2.1 (by omega))

private theorem medium_slack_unit (a b : Option R) (ea eb : Nat)
    (ha : PortAdmissible ea a) (hb : PortAdmissible eb b)
    (h : ea+eb ≤ 4) : delta a b (1:R) ≤ 1 := by
  by_cases ha1 : ea≤1
  · exact nonnegative_left a b 1 (admissible_nonnegative ea a ha ha1)
  by_cases hb1 : eb≤1
  · exact nonnegative_right a b 1 (admissible_nonnegative eb b hb hb1)
  exact both_bounded_unit a b (ha.2.2 (by omega)) (hb.2.2 (by omega))

private theorem medium_slack_heavy (a b : Option R) (w : R) (ea eb : Nat)
    (ha : PortAdmissible ea a) (hb : PortAdmissible eb b)
    (h : ea+eb=3) : delta a b w ≤ 1 := by
  by_cases ha1 : ea≤1
  · exact nonnegative_left a b w (admissible_nonnegative ea a ha ha1)
  · exact nonnegative_right a b w (admissible_nonnegative eb b hb (by omega))

attribute [local instance] Semiring.natCast

-- This is the complete weighted bridge budget, not only the final
-- arithmetic assuming the response classifications. All response
-- cases are computed symbolically, with arbitrary ordered-field values.
theorem bridge_budget (a b : Option R) (ea eb w : Nat) (hw : 1 ≤ w)
    (ha : PortAdmissible ea a) (hb : PortAdmissible eb b) :
    2*delta a b (w:R) ≤ (ea:Int)+eb+w-2 := by
  have hg := delta_le_two a b (w:R)
  by_cases hu : w=1
  · have hwc : (w:R)=1 := by subst w; simp [Semiring.natCast_one]
    rw [hwc] at hg ⊢
    by_cases h0 : ea+eb=0
    · have h1 : ea=0 := by omega
      have h2 : eb=0 := by omega
      subst ea; subst eb
      have hd := zero_slack_pair a b (1:R) (by grind) ha hb
      omega
    by_cases hsmall : ea+eb≤2
    · have hd := small_slack a b (1:R) ea eb ha hb hsmall
      omega
    by_cases hmedium : ea+eb≤4
    · have hd := medium_slack_unit a b ea eb ha hb hmedium
      omega
    omega
  · by_cases hsmall : ea+eb≤2
    · have hd := small_slack a b (w:R) ea eb ha hb hsmall
      omega
    by_cases hmedium : ea+eb=3
    · have hd := medium_slack_heavy a b (w:R) ea eb ha hb hmedium
      omega
    omega

#print axioms schurPolynomial
#print axioms bridgeCongruence
#print axioms hyperbolicShift
#print axioms delta_le_two
#print axioms opposite_pos_neg
#print axioms opposite_neg_pos
#print axioms pos_right_nonincrease
#print axioms pos_left_nonincrease
#print axioms positive_product
#print axioms negative_product
#print axioms nonnegative_left
#print axioms nonnegative_right
#print axioms both_nonnegative
#print axioms both_bounded_unit
#print axioms bridge_budget

end
end PaoneResponse4
