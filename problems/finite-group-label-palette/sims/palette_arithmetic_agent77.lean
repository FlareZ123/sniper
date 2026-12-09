import Std

namespace PaletteArithmetic

theorem weight_mod_four (d r c : Nat) (hc : c < 2)
    (hr : r % 2 = (c + d / 2) % 2) :
    (d + 2 * r) % 4 = (d % 2 + 2 * c) % 4 := by
  omega

theorem different_degree_parity (d₁ d₂ r₁ r₂ : Nat)
    (h : d₁ % 2 ≠ d₂ % 2) :
    (d₁ + 2 * r₁) % 4 ≠ (d₂ + 2 * r₂) % 4 := by
  omega

theorem same_degree_parity_different_color
    (d₁ d₂ r₁ r₂ c₁ c₂ : Nat)
    (hc₁ : c₁ < 2) (hc₂ : c₂ < 2)
    (hr₁ : r₁ % 2 = (c₁ + d₁ / 2) % 2)
    (hr₂ : r₂ % 2 = (c₂ + d₂ / 2) % 2)
    (hd : d₁ % 2 = d₂ % 2) (hc : c₁ ≠ c₂) :
    (d₁ + 2 * r₁) % 4 ≠ (d₂ + 2 * r₂) % 4 := by
  have h₁ := weight_mod_four d₁ r₁ c₁ hc₁ hr₁
  have h₂ := weight_mod_four d₂ r₂ c₂ hc₂ hr₂
  omega

end PaletteArithmetic
