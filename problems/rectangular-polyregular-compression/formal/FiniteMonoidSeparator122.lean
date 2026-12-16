import Std

namespace FiniteMonoidSeparator122

variable {M : Type} (mul : M → M → M)
local infixl:70 " *ₘ " => mul
variable (assoc : ∀ a b c : M, mul (mul a b) c = mul a (mul b c))
include assoc

theorem sandwich_inverse (m n : M) (h : n *ₘ m *ₘ n = n) :
    let f := m *ₘ n *ₘ m
    f *ₘ n *ₘ f = f ∧ n *ₘ f *ₘ n = n := by
  dsimp
  constructor
  · calc
      _ = m *ₘ (n *ₘ m *ₘ n) *ₘ m *ₘ n *ₘ m := by simp only [assoc]
      _ = m *ₘ n *ₘ m *ₘ n *ₘ m := by rw [h]
      _ = m *ₘ (n *ₘ m *ₘ n) *ₘ m := by simp only [assoc]
      _ = _ := by rw [h]
  · calc
      _ = (n *ₘ m *ₘ n) *ₘ m *ₘ n := by simp only [assoc]
      _ = _ := by rw [h, h]

theorem idempotent_baseline (a b c d e : M)
    (ha : a *ₘ b = e) (hc : c *ₘ d = e) (he : e *ₘ e = e) :
    let g := b *ₘ e *ₘ c
    let n := d *ₘ e *ₘ a
    g *ₘ n *ₘ g = g ∧ n *ₘ g *ₘ n = n := by
  dsimp
  constructor
  · calc
      _ = b *ₘ e *ₘ (c *ₘ d) *ₘ e *ₘ (a *ₘ b) *ₘ e *ₘ c := by simp only [assoc]
      _ = _ := by simp only [hc, ha, assoc b e e, he]
  · calc
      _ = d *ₘ e *ₘ (a *ₘ b) *ₘ e *ₘ (c *ₘ d) *ₘ e *ₘ a := by simp only [assoc]
      _ = _ := by simp only [ha, hc, assoc d e e, he]

theorem adjacent_sandwich (a b c d e : M)
    (ha : a *ₘ b = e) (hc : c *ₘ d = e) (he : e *ₘ e = e) :
    let m := b *ₘ c
    let n := d *ₘ e *ₘ a
    n *ₘ m *ₘ n = n ∧ m *ₘ n *ₘ m = b *ₘ e *ₘ c := by
  dsimp
  constructor
  · calc
      _ = d *ₘ e *ₘ (a *ₘ b) *ₘ (c *ₘ d) *ₘ e *ₘ a := by simp only [assoc]
      _ = _ := by simp only [ha, hc, assoc d e e, he]
  · calc
      _ = b *ₘ (c *ₘ d) *ₘ e *ₘ (a *ₘ b) *ₘ c := by simp only [assoc]
      _ = _ := by simp only [hc, ha, assoc b e e, he]

theorem within_child_sandwich (x m y e : M)
    (h : x *ₘ m *ₘ y = e) (he : e *ₘ e = e) :
    let n := y *ₘ e *ₘ x
    n *ₘ m *ₘ n = n ∧ m *ₘ n *ₘ m = (m *ₘ y) *ₘ e *ₘ (x *ₘ m) := by
  dsimp
  constructor
  · calc
      _ = y *ₘ e *ₘ (x *ₘ m *ₘ y) *ₘ e *ₘ x := by simp only [assoc]
      _ = _ := by simp only [h, assoc y e e, he]
  · simp only [assoc]

#print axioms sandwich_inverse
#print axioms idempotent_baseline
#print axioms adjacent_sandwich
#print axioms within_child_sandwich
end FiniteMonoidSeparator122
