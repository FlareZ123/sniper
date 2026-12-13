import Std

namespace TwinSupport83

/-- For F2-valued additive maps, support inclusion and a nonzero left map imply equality. -/
theorem support_linear {X : Type} [Add X] (p q : X → Bool)
    (hp : ∀ x y, p (x+y) = (p x ^^ p y))
    (hq : ∀ x y, q (x+y) = (q x ^^ q y))
    (h : ∀ x, p x = true → q x = true)
    (w : X) (hw : p w = true) : ∀ x, p x = q x := by
  intro x
  have qw := h w hw
  cases hpx : p x with
  | true => rw [h x hpx]
  | false =>
    have hpwx : p (x+w) = true := by simp [hp, hpx, hw]
    have hqwx := h (x+w) hpwx
    rw [hq, qw] at hqwx
    cases hx : q x <;> simp_all

/-- A nonzero binary bilinear form cannot have strictly smaller support than another. -/
theorem support_bilinear {X Y : Type} [Add X] [Add Y]
    (p q : X → Y → Bool)
    (hpL : ∀ x z y, p (x+z) y = (p x y ^^ p z y))
    (hqL : ∀ x z y, q (x+z) y = (q x y ^^ q z y))
    (hpR : ∀ x y w, p x (y+w) = (p x y ^^ p x w))
    (hqR : ∀ x y w, q x (y+w) = (q x y ^^ q x w))
    (h : ∀ x y, p x y = true → q x y = true)
    (x0 : X) (y0 : Y) (h0 : p x0 y0 = true) :
    ∀ x y, p x y = q x y := by
  have slice : ∀ x, (∃ w, p x w = true) → ∀ y, p x y = q x y := by
    intro x hx
    obtain ⟨w, hw⟩ := hx
    exact support_linear (p x) (q x) (hpR x) (hqR x) (h x) w hw
  intro x y
  by_cases hx : ∃ w, p x w = true
  · exact slice x hx y
  · have hpx : ∀ w, p x w = false := by
      intro w
      cases h' : p x w with
      | false => rfl
      | true => exact False.elim (hx ⟨w,h'⟩)
    have ha : p (x+x0) y0 = true := by simp [hpL, hpx, h0]
    have h1 := slice (x+x0) ⟨y0,ha⟩ y
    have h2 := slice x0 ⟨y0,h0⟩ y
    rw [hpL, hqL, hpx, h2] at h1
    cases hq : q x y <;> cases hq0 : q x0 y <;> simp_all

#print axioms support_linear
#print axioms support_bilinear

end TwinSupport83
