import Std

namespace DirectorCaro

-- A shifted positive, strictly increasing size tuple can always be
-- decreased by one while preserving those constraints, provided its
-- total is above the triangular minimum.  Use offsets from 1,2,...,r.
def Inc : List Nat → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => a ≤ b ∧ Inc (b :: xs)

def lowerFirstPositive : List Nat → List Nat
  | [] => []
  | a :: xs => if a = 0 then 0 :: lowerFirstPositive xs else (a-1) :: xs

theorem lower_len (xs : List Nat) : (lowerFirstPositive xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    by_cases h : a = 0 <;> simp [lowerFirstPositive, h, ih]

theorem lower_sum (xs : List Nat) : (lowerFirstPositive xs).sum = xs.sum - 1 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    by_cases h : a = 0
    · simp [lowerFirstPositive, h, ih]
    · simp [lowerFirstPositive, h]; omega

theorem lower_inc (xs : List Nat) (h : Inc xs) : Inc (lowerFirstPositive xs) := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => by_cases ha : a = 0 <;> simp [lowerFirstPositive, ha, Inc]
    | cons b ys =>
      have hab : a ≤ b := h.1
      have hb : Inc (b :: ys) := h.2
      by_cases ha : a = 0
      · have ht := ih hb
        by_cases hz : b = 0 <;> simp [lowerFirstPositive, ha, hz, Inc] at ht ⊢ <;> exact ht
      · simp [lowerFirstPositive, ha, Inc, hb]; omega

def PointwiseLE : List Nat → List Nat → Prop
  | [], [] => True
  | a :: xs, b :: ys => a ≤ b ∧ PointwiseLE xs ys
  | _, _ => False

theorem pw_refl (xs : List Nat) : PointwiseLE xs xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih => exact ⟨Nat.le_refl _, ih⟩

theorem pw_trans (xs ys zs : List Nat) (h₁ : PointwiseLE xs ys)
    (h₂ : PointwiseLE ys zs) : PointwiseLE xs zs := by
  induction xs generalizing ys zs with
  | nil => cases ys <;> cases zs <;> simp_all [PointwiseLE]
  | cons a xs ih =>
    cases ys with
    | nil => contradiction
    | cons b ys =>
      cases zs with
      | nil => contradiction
      | cons c zs => exact ⟨Nat.le_trans h₁.1 h₂.1, ih ys zs h₁.2 h₂.2⟩

theorem lower_pw (xs : List Nat) : PointwiseLE (lowerFirstPositive xs) xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    by_cases h : a = 0
    · simp [lowerFirstPositive, h, PointwiseLE, ih]
    · simp [lowerFirstPositive, h, PointwiseLE, pw_refl]

def lowerBy : Nat → List Nat → List Nat
  | 0, xs => xs
  | t+1, xs => lowerBy t (lowerFirstPositive xs)

theorem lowerBy_spec (t : Nat) (xs : List Nat) (h : Inc xs) :
    Inc (lowerBy t xs) ∧ (lowerBy t xs).length = xs.length ∧ (lowerBy t xs).sum = xs.sum - t := by
  induction t generalizing xs with
  | zero => simp [lowerBy, h]
  | succ t ih =>
    have hp := ih (lowerFirstPositive xs) (lower_inc xs h)
    simp [lowerBy, hp.1, hp.2.1, hp.2.2, lower_len, lower_sum]
    omega

theorem lowerBy_pointwise (t : Nat) (xs : List Nat) : PointwiseLE (lowerBy t xs) xs := by
  induction t generalizing xs with
  | zero => exact pw_refl xs
  | succ t ih => exact pw_trans _ _ _ (ih (lowerFirstPositive xs)) (lower_pw xs)

-- Pure arithmetic in the all-good correction: the coefficient
-- 8 B / A + 8 B^2 / A^2 is at most 80/81 if A >= 9 B.
theorem correctionCoefficient (A B : Nat) (h : 9*B ≤ A) :
    81*(8*B*A+8*B*B) ≤ 80*A*A := by
  have h1 := Nat.mul_le_mul_right A h
  have h2 := Nat.mul_le_mul_left (9*B) h
  -- Normalize products before combining the two inequalities.
  grind

#print axioms lowerBy_spec
#print axioms lowerBy_pointwise
#print axioms correctionCoefficient
end DirectorCaro
