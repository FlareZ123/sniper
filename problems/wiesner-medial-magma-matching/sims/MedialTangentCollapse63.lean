import Std

namespace MedialTangentCollapse63

variable {A : Type} (op : A → A → A)
def Medial : Prop := ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d)

-- A monochromatic triangle, with common prescribed diagonal,
-- forces star annihilation of its edge label.
theorem triangle_forces_star (hm : Medial op) (star a b c z : A)
    (haa : op a a = star) (hbb : op b b = star)
    (hab : op a b = z) (hac : op a c = z) (hbc : op b c = z) :
    op star z = op star star := by
  have hz := hm a a b b
  rw [haa, hbb, hab] at hz
  have hw := hm a a b c
  rw [haa, hab, hac, hbc] at hw
  exact hw.trans hz.symm

-- A shared-row witness converts a bad inner-square pair to a bad star product.
theorem witness_identity (hm : Medial op) (star a b c z w : A)
    (haa : op a a = star) (hab : op a b = z) (hac : op a c = w) :
    op star (op b c) = op z w := by
  simpa only [haa, hab, hac] using hm a a b c

theorem forced_slope_count (q m g f : Nat)
    (hm : 2*m+1=q) (hg : 6*g+3=q) (hf : m=g+f) : 3*f=q := by
  omega

-- Generic finite sums, allowing arbitrary finite index lists.
def ss {α : Type} : List α → (α → Nat) → Nat
  | [], _ => 0
  | a::as, f => f a + ss as f

theorem ss_congr {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ a, f a = g a) : ss xs f = ss xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [ss, h a, ih]

theorem ss_zero {α : Type} (xs : List α) : ss xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [ss, ih]

theorem ss_add {α : Type} (xs : List α) (f g : α → Nat) :
    ss xs (fun a => f a + g a) = ss xs f + ss xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [ss, ih]; ac_rfl

theorem ss_mul_left {α : Type} (xs : List α) (f : α → Nat) (k : Nat) :
    ss xs (fun a => k*f a) = k*ss xs f := by
  induction xs with
  | nil => simp [ss]
  | cons a xs ih => simp only [ss, ih, Nat.mul_add]

theorem ss_mul_right {α : Type} (xs : List α) (f : α → Nat) (k : Nat) :
    ss xs (fun a => f a*k) = ss xs f*k := by
  induction xs with
  | nil => simp [ss]
  | cons a xs ih => simp only [ss, ih, Nat.add_mul]

theorem ss_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Nat) :
    ss xs (fun a => ss ys (fun b => f a b)) =
    ss ys (fun b => ss xs (fun a => f a b)) := by
  induction xs with
  | nil => simp [ss, ss_zero]
  | cons a xs ih =>
    simp only [ss, ih, ss_add]

theorem ss_mul_sum {α β : Type} (xs : List α) (ys : List β)
    (f : α → Nat) (g : β → Nat) :
    ss xs f * ss ys g = ss xs (fun a => ss ys (fun b => f a * g b)) := by
  rw [← ss_mul_right]
  apply ss_congr
  intro a
  rw [ss_mul_left]

-- This is the complete Gram/co-occurrence double-counting identity used
-- in the arbitrary-retention divergence argument, not only a scalar check.
theorem gram_square {α β : Type} (rows : List α) (labels : List β)
    (h : α → β → Nat) :
    ss labels (fun z => ss labels (fun w =>
      (ss rows (fun a => h a z*h a w)) * (ss rows (fun a => h a z*h a w)))) =
    ss rows (fun a => ss rows (fun b =>
      (ss labels (fun z => h a z*h b z)) * (ss labels (fun z => h a z*h b z)))) := by
  let F : α → α → β → β → Nat := fun a b z w => (h a z*h a w)*(h b z*h b w)
  calc
    _ = ss labels (fun z => ss labels (fun w => ss rows (fun a => ss rows (fun b => F a b z w)))) := by
      apply ss_congr; intro z
      apply ss_congr; intro w
      exact ss_mul_sum rows rows _ _
    _ = ss labels (fun z => ss rows (fun a => ss labels (fun w => ss rows (fun b => F a b z w)))) := by
      apply ss_congr; intro z
      exact ss_swap labels rows _
    _ = ss rows (fun a => ss labels (fun z => ss labels (fun w => ss rows (fun b => F a b z w)))) := ss_swap labels rows _
    _ = ss rows (fun a => ss labels (fun z => ss rows (fun b => ss labels (fun w => F a b z w)))) := by
      apply ss_congr; intro a
      apply ss_congr; intro z
      exact ss_swap labels rows _
    _ = ss rows (fun a => ss rows (fun b => ss labels (fun z => ss labels (fun w => F a b z w)))) := by
      apply ss_congr; intro a
      exact ss_swap labels rows _
    _ = _ := by
      apply ss_congr; intro a
      apply ss_congr; intro b
      rw [ss_mul_sum labels labels]
      apply ss_congr; intro z
      apply ss_congr; intro w
      unfold F
      ac_rfl

#print axioms triangle_forces_star
#print axioms witness_identity
#print axioms forced_slope_count
#print axioms gram_square
end MedialTangentCollapse63
