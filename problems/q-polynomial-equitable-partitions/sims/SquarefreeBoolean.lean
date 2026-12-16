import Std

def bitValue (b : Bool) : Int := if b then 1 else 0

theorem bool_rectangle (a b c d : Bool)
    (h : bitValue a + bitValue d = bitValue b + bitValue c) :
    a = b ∨ a = c ∨ b = d ∨ c = d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [bitValue]

theorem additive_boolean_separation {α β : Type}
    (f : α → β → Bool) (u : α → Int) (v : β → Int)
    (h : ∀ x y, bitValue (f x y) = u x + v y) :
    (∀ x1 x2, u x1 = u x2) ∨ (∀ y1 y2, v y1 = v y2) := by
  by_cases hu : ∀ x1 x2, u x1 = u x2
  · exact Or.inl hu
  · right
    push_neg at hu
    obtain ⟨x1, x2, hux⟩ := hu
    intro y1 y2
    have hcross :
        bitValue (f x1 y1) + bitValue (f x2 y2) =
        bitValue (f x1 y2) + bitValue (f x2 y1) := by
      rw [h x1 y1, h x2 y2, h x1 y2, h x2 y1]
      omega
    have hcol1 : f x1 y1 ≠ f x2 y1 := by
      intro heq
      have hEq : u x1 + v y1 = u x2 + v y1 := by
        calc
          u x1 + v y1 = bitValue (f x1 y1) := (h x1 y1).symm
          _ = bitValue (f x2 y1) := by simp [heq]
          _ = u x2 + v y1 := h x2 y1
      exact hux (by omega)
    have hcol2 : f x1 y2 ≠ f x2 y2 := by
      intro heq
      have hEq : u x1 + v y2 = u x2 + v y2 := by
        calc
          u x1 + v y2 = bitValue (f x1 y2) := (h x1 y2).symm
          _ = bitValue (f x2 y2) := by simp [heq]
          _ = u x2 + v y2 := h x2 y2
      exact hux (by omega)
    rcases bool_rectangle (f x1 y1) (f x1 y2) (f x2 y1) (f x2 y2) hcross with hab | hac | hbd | hcd
    · have h1 := h x1 y1
      have h2 := h x1 y2
      rw [hab] at h2
      omega
    · exact False.elim (hcol1 hac)
    · exact False.elim (hcol2 hbd)
    · have h1 := h x2 y1
      have h2 := h x2 y2
      rw [hcd] at h2
      omega
