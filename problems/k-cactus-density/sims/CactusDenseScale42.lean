import Std

namespace CactusDenseScale42

/-- Erdos-Gallai's two doubled-edge upper bounds for a component with
matching-cover parameter `a`.  `e` is twice the actual edge count. -/
def EGCap (a s e : Nat) : Prop :=
  (s ≤ a + 1 → e ≤ s * (s - 1)) ∧
  (a + 1 ≤ s → (e ≤ a * (a + 1) ∨ 4 * e + a * a ≤ 4 * a * s))

/-- The matching-derived doubled-edge cap follows from the two
Erdos-Gallai cases; unlike the earlier helper, it is not assumed. -/
theorem component_cap {a s e : Nat} (h : EGCap a s e) : e ≤ a * s := by
  by_cases hs : s ≤ a + 1
  · have he := h.1 hs
    have hs' : s - 1 ≤ a := by omega
    calc
      e ≤ s * (s - 1) := he
      _ ≤ s * a := Nat.mul_le_mul_left s hs'
      _ = a * s := Nat.mul_comm s a
  · have hl : a + 1 ≤ s := by omega
    rcases h.2 hl with he | he
    · exact le_trans he (Nat.mul_le_mul_left a (by omega))
    · have hfour : 4 * e ≤ 4 * (a * s) := by omega
      exact Nat.le_of_mul_le_mul_left hfour (by decide)

/-- The small-component deficit absorbs any `g≤a/4` when the component
is at least `g` vertices below the matching-cover scale. -/
theorem small_component_deficit {a s e g : Nat} (h : EGCap a s e)
    (hg : 4 * g ≤ a) (hs : s + g ≤ a + 1) :
    e + g * s ≤ a * s := by
  have he := h.1 (by omega)
  have hs' : s - 1 ≤ a := by omega
  have h1 : e ≤ s * a := by
    calc
      e ≤ s * (s - 1) := he
      _ ≤ s * a := Nat.mul_le_mul_left s hs'
  omega

/-- The large-component deficit absorbs `g a` when the component is
at least `g` vertices above the matching-cover scale. -/
theorem large_component_deficit {a s e g : Nat} (h : EGCap a s e)
    (hg : 4 * g ≤ a) (hs : a + g + 1 ≤ s) :
    e + g * a ≤ a * s := by
  rcases h.2 (by omega) with he | he
  · have hgap : g ≤ s - (a + 1) := by omega
    have hmul : g * a ≤ a * (s - (a + 1)) := Nat.mul_le_mul_left a hgap
    omega
  · have hga : 4 * (g * a) ≤ a * a := by
      have := Nat.mul_le_mul_left a hg
      omega
    have hfour : 4 * (e + g * a) ≤ 4 * (a * s) := by omega
    exact Nat.le_of_mul_le_mul_left hfour (by decide)

end CactusDenseScale42
