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


namespace Degree48

/-- A nonzero element of F_3 has square one. -/
theorem square_eq_one_of_ne_zero (r : F3) (h : r ≠ 0) : r ^ 2 = 1 := by
  cases r using Fin.cases with
  | zero => contradiction
  | succ r =>
    cases r using Fin.cases with
    | zero => rfl
    | succ r =>
      cases r using Fin.cases with
      | zero => rfl
      | succ r => exact Fin.elim0 r

/-- The row relation has no solution when its leading coefficient vanishes. -/
theorem row_relation_impossible_at_zero (x y : F3) :
    (0 : F3) ^ 2 * (x + y) ≠ 1 := by
  simp

/-- The same row relation is solvable for every nonzero leading coefficient. -/
theorem row_relation_solvable_when_nonzero (r : F3) (h : r ≠ 0) :
    ∃ x y : F3, r ^ 2 * (x + y) = 1 := by
  refine ⟨1, 0, ?_⟩
  simp [square_eq_one_of_ne_zero r h]

end Degree48
