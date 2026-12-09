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
    · have hfour : 4 * e ≤ 4 * (a * s) := by
        calc
          4 * e ≤ 4 * e + a * a := Nat.le_add_right _ _
          _ ≤ 4 * a * s := he
      exact Nat.le_of_mul_le_mul_left hfour (by decide)

/-- The small-component deficit absorbs any `g≤a/4` when the component
is at least `g` vertices below the matching-cover scale. -/
theorem small_component_deficit {a s e g : Nat} (h : EGCap a s e)
    (hs : s + g ≤ a + 1) :
    e + g * s ≤ a * s := by
  have he := h.1 (by omega)
  have hs' : s - 1 + g ≤ a := by omega
  calc
    e + g * s ≤ s * (s - 1) + g * s := Nat.add_le_add_right he _
    _ = s * (s - 1 + g) := by
      simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
    _ ≤ s * a := Nat.mul_le_mul_left s hs'
    _ = a * s := Nat.mul_comm s a

/-- The large-component deficit absorbs `g a` when the component is
at least `g` vertices above the matching-cover scale. -/
theorem large_component_deficit {a s e g : Nat} (h : EGCap a s e)
    (hg : 4 * g ≤ a) (hs : a + g + 1 ≤ s) :
    e + g * a ≤ a * s := by
  rcases h.2 (by omega) with he | he
  · have hs' : a + 1 + g ≤ s := by omega
    calc
      e + g * a ≤ a * (a + 1) + g * a := Nat.add_le_add_right he _
      _ = a * (a + 1 + g) := by
        simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
      _ ≤ a * s := Nat.mul_le_mul_left a hs'
  · have hmul : a * (4 * g) ≤ a * a := Nat.mul_le_mul_left a hg
    have hga : 4 * (g * a) ≤ a * a := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hmul
    have hfour : 4 * (e + g * a) ≤ 4 * (a * s) := by
      calc
        4 * (e + g * a) = 4 * e + 4 * (g * a) := Nat.mul_add _ _ _
        _ ≤ 4 * e + a * a := Nat.add_le_add_left hga _
        _ ≤ 4 * a * s := he
    exact Nat.le_of_mul_le_mul_left hfour (by decide)

/-- Summing the component deficits is valid when each component satisfies
its two Erdos-Gallai alternatives; the cap is derived, not assumed. -/
theorem sum_deficits {a : Nat} {components : List (Nat × Nat)}
    (h : ∀ s e, (s, e) ∈ components → EGCap a s e) :
    components.foldl (fun z p => z + (a * p.1 - p.2)) 0 =
      a * (components.foldl (fun z p => z + p.1) 0) -
      components.foldl (fun z p => z + p.2) 0 := by
  induction components with
  | nil => simp
  | cons p ps ih =>
    simp only [List.foldl_cons]
    have hp := component_cap (h p.1 p.2 (by simp))
    have ih' := ih (by
      intro s e hs
      exact h s e (by simp [hs]))
    omega

end CactusDenseScale42
