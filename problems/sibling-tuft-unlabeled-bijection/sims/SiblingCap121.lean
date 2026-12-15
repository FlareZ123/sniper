import Std

/-! Direct exact-stratum cancellation: the four cap-offset copies replace
recursive bijective subtraction.  A true bit means the respective cap has
been decreased by one.  This file verifies the new sign-reversing operation
on those copies and its composition with the cap-wise cancellation. -/
namespace SiblingCap121

abbrev Offset := Bool × Bool

def valid (belowS belowT : Bool) (x : Offset) : Prop :=
  (x.1 = true → belowS = true) ∧ (x.2 = true → belowT = true)

def sign (x : Offset) : Bool := x.1 == x.2

def toggle (belowS belowT : Bool) (x : Offset) : Offset :=
  if belowS then (!x.1,x.2) else if belowT then (x.1,!x.2) else x

theorem toggle_valid (s t : Bool) (x : Offset) (h : valid s t x) :
    valid s t (toggle s t x) := by
  rcases x with ⟨i,j⟩
  cases s <;> cases t <;> cases i <;> cases j <;> simp_all [valid,toggle]

theorem toggle_involution (s t : Bool) (x : Offset) :
    toggle s t (toggle s t x) = x := by
  rcases x with ⟨i,j⟩
  cases s <;> cases t <;> cases i <;> cases j <;> rfl

theorem toggle_flip (s t : Bool) (x : Offset) (h : toggle s t x ≠ x) :
    sign (toggle s t x) = !sign x := by
  rcases x with ⟨i,j⟩
  cases s <;> cases t <;> cases i <;> cases j <;> simp_all [sign,toggle]

theorem toggle_fixed (s t : Bool) (x : Offset) :
    toggle s t x = x ↔ s = false ∧ t = false := by
  rcases x with ⟨i,j⟩
  cases s <;> cases t <;> cases i <;> cases j <;> decide

theorem exact_fixed (s t : Bool) (x : Offset) (h : valid s t x) :
    toggle s t x = x ↔ s = false ∧ t = false ∧ x = (false,false) := by
  rcases x with ⟨i,j⟩
  cases s <;> cases t <;> cases i <;> cases j <;> simp_all [valid,toggle]

theorem fixed_positive (s t : Bool) (x : Offset) (hv : valid s t x)
    (hf : toggle s t x = x) : sign x = true := by
  rw [(exact_fixed s t x hv).mp hf |>.2.2]
  rfl

-- Literal cap correspondence, including s=0 or t=0 (no negative cap).
def Fits (s t a b : Nat) (x : Offset) : Prop :=
  a + x.1.toNat ≤ s ∧ b + x.2.toNat ≤ t

theorem offset_semantics (s t a b : Nat) (x : Offset)
    (ha : a ≤ s) (hb : b ≤ t) :
    Fits s t a b x ↔ valid (decide (a < s)) (decide (b < t)) x := by
  rcases x with ⟨i,j⟩
  cases i <;> cases j <;> simp [Fits,valid] <;> omega

theorem literal_exact (s t a b : Nat) (x : Offset) (h : Fits s t a b x) :
    toggle (decide (a < s)) (decide (b < t)) x = x ↔
    a = s ∧ b = t ∧ x = (false,false) := by
  have ha : a ≤ s := by unfold Fits at h; omega
  have hb : b ≤ t := by unfold Fits at h; omega
  rw [exact_fixed _ _ _ ((offset_semantics s t a b x ha hb).mp h)]
  constructor
  · rintro ⟨hs,ht,hx⟩
    have hns : ¬ a < s := of_decide_eq_false hs
    have hnt : ¬ b < t := of_decide_eq_false ht
    exact ⟨by omega,by omega,hx⟩
  · rintro ⟨rfl,rfl,rfl⟩
    simp

-- Merge a sign-reversing involution with a second sign-reversing involution
-- acting only on its fixed states. The latter may move between cap copies.
variable {A : Type}

noncomputable def merge (J : A → A) (I : {x : A // J x = x} → {x : A // J x = x})
    (x : A) : A := by
  classical
  exact if h : J x = x then (I ⟨x,h⟩).val else J x

theorem merge_involution (J : A → A) (Jinv : ∀ x, J (J x) = x)
    (I : {x : A // J x = x} → {x : A // J x = x})
    (Iinv : ∀ x, I (I x) = x) (x : A) :
    merge J I (merge J I x) = x := by
  classical
  by_cases hx : J x = x
  · have hI := (I ⟨x,hx⟩).property
    simp only [merge,dite_eq_left hx,dite_eq_left hI]
    exact congrArg Subtype.val (Iinv ⟨x,hx⟩)
  · have hJ : J (J x) ≠ J x := by rw [Jinv]; exact Ne.symm hx
    rw [show merge J I x = J x by simp [merge,hx]]
    rw [show merge J I (J x) = J (J x) by simp [merge,hJ],Jinv]

theorem merge_fixed (J : A → A)
    (I : {x : A // J x = x} → {x : A // J x = x}) (x : A) :
    merge J I x = x ↔ ∃ h : J x = x, I ⟨x,h⟩ = ⟨x,h⟩ := by
  classical
  by_cases hx : J x = x
  · simp only [merge,dite_eq_left hx]
    constructor
    · intro h
      exact ⟨hx,Subtype.ext h⟩
    · rintro ⟨h,hh⟩
      exact congrArg Subtype.val hh
  · simp [merge,hx]

theorem merge_flip (J : A → A) (I : {x : A // J x = x} → {x : A // J x = x})
    (sgn : A → Bool) (Jflip : ∀ x, J x ≠ x → sgn (J x) = !sgn x)
    (Iflip : ∀ x, I x ≠ x → sgn (I x).val = !sgn x.val)
    (x : A) (h : merge J I x ≠ x) : sgn (merge J I x) = !sgn x := by
  classical
  by_cases hx : J x = x
  · simp only [merge,dite_eq_left hx] at h ⊢
    exact Iflip ⟨x,hx⟩ (fun he => h (congrArg Subtype.val he))
  · simp [merge,hx,Jflip x hx]

#print axioms exact_fixed
#print axioms offset_semantics
#print axioms literal_exact
#print axioms merge_involution
#print axioms merge_fixed
#print axioms merge_flip
end SiblingCap121
