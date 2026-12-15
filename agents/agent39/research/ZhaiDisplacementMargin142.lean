import Std

namespace ZhaiDisplacementMargin142

/-- The positive common numerator in the displacement-two endpoint comparison,
after q=k+L, b=L-1, and c=k-3. -/
def margin (b c : Nat) : Nat :=
  3*b^4 + 2*b^3*c^2 + 12*b^3*c + 27*b^3 +
  4*b^2*c^3 + 27*b^2*c^2 + 70*b^2*c + 66*b^2 +
  2*b*c^4 + 18*b*c^3 + 63*b*c^2 + 106*b*c + 54*b +
  4*c^3 + 40*c^2 + 130*c + 132

/-- Every term is nonnegative and the constant term is strictly positive.
The algebraic identification of this polynomial with the scaled rational
margin is recorded in the accompanying audit note. -/
theorem margin_positive (b c : Nat) : 0 < margin b c := by
  unfold margin
  omega

#print axioms margin_positive

end ZhaiDisplacementMargin142
