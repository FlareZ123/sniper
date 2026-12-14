import Std

namespace Q104Gap45

/-- Affine gap amplification for a positive integer objective. -/
def amplify (scale value : Nat) : Nat := 1 + scale * (value - 1)

theorem amplify_one (scale : Nat) : amplify scale 1 = 1 := by
  simp [amplify]

theorem amplify_positive (scale value : Nat) : 1 <= amplify scale value := by
  unfold amplify
  omega

theorem amplify_no (scale value : Nat) (hv : 2 <= value) :
    scale + 1 <= amplify scale value := by
  have hsub : 1 <= value - 1 := by omega
  have hmul := Nat.mul_le_mul_left scale hsub
  simp only [Nat.mul_one] at hmul
  unfold amplify
  omega

theorem amplify_one_iff (scale value : Nat) (hs : 1 <= scale)
    (hv : 1 <= value) : amplify scale value = 1 ↔ value = 1 := by
  constructor
  · intro h
    by_cases hn : value = 1
    · exact hn
    · have h2 : 2 <= value := by omega
      have hgap := amplify_no scale value h2
      omega
  · intro h
    rw [h, amplify_one]

theorem no_case_exponential (L value : Nat) (hv : 2 <= value) :
    2 ^ L + 1 <= amplify (2 ^ L) value :=
  amplify_no (2 ^ L) value hv

theorem yes_case {X : Type} (f : X → Nat) (scale : Nat)
    (h : ∃ x, f x = 1) : ∃ x, amplify scale (f x) = 1 := by
  obtain ⟨x, hx⟩ := h
  exact ⟨x, by rw [hx, amplify_one]⟩

theorem no_case {X : Type} (f : X → Nat) (scale : Nat)
    (h : ∀ x, 2 <= f x) : ∀ x, scale + 1 <= amplify scale (f x) := by
  intro x
  exact amplify_no scale (f x) (h x)

/-- If the approximation factor is R and the NO optimum is > R^2,
    symmetric multiplicative approximations are distinguishable. -/
theorem symmetric_gap (R opt estimate : Nat)
    (hopt : R * R < opt) (happrox : opt <= R * estimate) : R < estimate := by
  by_cases hle : estimate <= R
  · have hm := Nat.mul_le_mul_left R hle
    omega
  · omega

end Q104Gap45

#print axioms Q104Gap45.amplify_one
#print axioms Q104Gap45.amplify_no
#print axioms Q104Gap45.amplify_one_iff
#print axioms Q104Gap45.no_case_exponential
#print axioms Q104Gap45.yes_case
#print axioms Q104Gap45.no_case
#print axioms Q104Gap45.symmetric_gap
