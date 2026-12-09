import Std

/-! A literal two-block augmentation theorem.  The free left/right blocks
are identified by the first composite bijection.  Each occupied pair is
indexed by the free left block with its single omitted point removed.
The geometry giving these identifications is proved in the manuscript. -/
namespace HermitianDualMatching16

inductive Side (X : Type) (h0 h1 : X) where
  | free : X → Side X h0 h1
  | occ0 : {x : X // x ≠ h0} → Side X h0 h1
  | occ1 : {x : X // x ≠ h1} → Side X h0 h1

variable {X : Type} {h0 h1 : X}

-- Only the original occupied matchings and the two free-block detours.
inductive Allowed (T : X → X) : Side X h0 h1 → Side X h0 h1 → Prop where
  | free0 (x : {x : X // x ≠ h0}) : Allowed T (.free x.1) (.occ0 x)
  | free1 (x : {x : X // x ≠ h1}) : Allowed T (.free x.1) (.occ1 x)
  | stay0 (x : {x : X // x ≠ h0}) : Allowed T (.occ0 x) (.occ0 x)
  | stay1 (x : {x : X // x ≠ h1}) : Allowed T (.occ1 x) (.occ1 x)
  | exit0 (x : {x : X // x ≠ h0}) : Allowed T (.occ0 x) (.free x.1)
  | exit1 (x : {x : X // x ≠ h1}) : Allowed T (.occ1 x) (.free (T x.1))

variable (A : X → Prop) [DecidablePred A]
variable (a0 : A h0) (a1 : ¬ A h1)
variable (T U : X → X)
variable (TU : ∀ x, T (U x) = x) (UT : ∀ x, U (T x) = x)
variable (stable : ∀ x, A (T x) ↔ A x)

def forward : Side X h0 h1 → Side X h0 h1
  | .free x => if ha : A x then .occ1 ⟨x, fun e => a1 (e ▸ ha)⟩
                           else .occ0 ⟨x, fun e => ha (e ▸ a0)⟩
  | .occ0 x => if A x.1 then .occ0 x else .free x.1
  | .occ1 x => if A x.1 then .free (T x.1) else .occ1 x

def backward : Side X h0 h1 → Side X h0 h1
  | .free y => if ha : A y then
      .occ1 ⟨U y, by
        intro e
        apply a1
        have hU : A (U y) := (stable (U y)).mp (by rw [TU y]; exact ha)
        simpa [e] using hU⟩
    else .occ0 ⟨y, fun e => ha (e ▸ a0)⟩
  | .occ0 y => if A y.1 then .occ0 y else .free y.1
  | .occ1 y => if A y.1 then .free y.1 else .occ1 y

-- A stable set containing exactly the first missing input permits a perfect
-- matching even when neither three-edge detour is individually complete.
theorem forward_allowed (x : Side X h0 h1) :
    Allowed T (h0 := h0) (h1 := h1) x (forward A a0 a1 T x) := by
  cases x with
  | free x =>
    by_cases h : A x
    · simp [forward, h]; exact @Allowed.free1 X h0 h1 T ⟨x, fun e => a1 (e ▸ h)⟩
    · simp [forward, h]; exact @Allowed.free0 X h0 h1 T ⟨x, fun e => h (e ▸ a0)⟩
  | occ0 x =>
    by_cases h : A x.1
    · simp [forward, h]; exact Allowed.stay0 _
    · simp [forward, h]; exact Allowed.exit0 _
  | occ1 x =>
    by_cases h : A x.1
    · simp [forward, h]; exact Allowed.exit1 _
    · simp [forward, h]; exact Allowed.stay1 _

include UT in
theorem left_inverse (x : Side X h0 h1) :
    backward A a0 a1 T U TU stable (forward A a0 a1 T x) = x := by
  cases x with
  | free x =>
    by_cases h : A x <;> simp [forward, backward, h]
  | occ0 x =>
    by_cases h : A x.1 <;> simp [forward, backward, h]
  | occ1 x =>
    by_cases h : A x.1
    · have hT : A (T x.1) := (stable x.1).mpr h
      simp [forward, backward, h, hT, UT]
    · simp [forward, backward, h]

theorem right_inverse (y : Side X h0 h1) :
    forward A a0 a1 T (backward A a0 a1 T U TU stable y) = y := by
  cases y with
  | free y =>
    by_cases h : A y
    · have hU : A (U y) := (stable (U y)).mp (by rw [TU y]; exact h)
      simp [forward, backward, h, hU, TU]
    · simp [forward, backward, h]
  | occ0 y =>
    by_cases h : A y.1 <;> simp [forward, backward, h]
  | occ1 y =>
    by_cases h : A y.1 <;> simp [forward, backward, h]

-- Full graph-level perfect matching of the normalized 3-block subgraph,
-- not merely a cardinality inequality or a finite instance.
include A a0 a1 U TU UT stable in
theorem two_block_perfect_matching :
    ∃ f g : Side X h0 h1 → Side X h0 h1,
      (∀ x, Allowed T x (f x)) ∧ (∀ x, g (f x) = x) ∧ (∀ y, f (g y) = y) := by
  exact ⟨forward A a0 a1 T, backward A a0 a1 T U TU stable,
    forward_allowed A a0 a1 T, left_inverse A a0 a1 T U TU UT stable,
    right_inverse A a0 a1 T U TU stable⟩

#print axioms forward_allowed
#print axioms left_inverse
#print axioms right_inverse
#print axioms two_block_perfect_matching
end HermitianDualMatching16
