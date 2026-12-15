namespace Degree48

/-- The coefficient field used by the leading-residue calculation. -/
abbrev F3 := Fin 3

/-- Frobenius is the identity on the prime field F_3. -/
theorem cube_eq_self (x : F3) : x ^ 3 = x := by
  cases x using Fin.cases with
  | zero => rfl
  | succ x =>
    cases x using Fin.cases with
    | zero => rfl
    | succ x =>
      cases x using Fin.cases with
      | zero => rfl
      | succ x => exact Fin.elim0 x

/-- The polynomial cube map is additive over F_3. -/
theorem frobenius_add (x y : F3) : (x + y) ^ 3 = x ^ 3 + y ^ 3 := by
  simp [cube_eq_self]

/-- Four summands obey the Frobenius identity used for top B-coefficients. -/
theorem frobenius_four (a b c d : F3) :
    (a + b + c + d) ^ 3 = a ^ 3 + b ^ 3 + c ^ 3 + d ^ 3 := by
  simp [cube_eq_self]

/-- If the four top coefficients sum to zero, their cubes sum to zero. -/
theorem top_cube_coefficient_cancels
    (a b c d : F3) (h : a + b + c + d = 0) :
    a ^ 3 + b ^ 3 + c ^ 3 + d ^ 3 = 0 := by
  rw [← frobenius_four, h]
  rfl

end Degree48
