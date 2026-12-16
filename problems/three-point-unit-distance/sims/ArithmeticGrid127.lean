import Std

namespace ArithmeticGrid127

variable {R : Type} [Lean.Grind.CommRing R]

-- A, B are squared leg lengths, C is the inner product; K/L is
-- squared circumdiameter.  The implication is denominator-cleared.
theorem discriminantIdentity (A B C K L : R)
    (h : K*(A*B-C*C)=L*A*B*(A+B-2*C)) :
    (K*C-L*A*B)^2 = A*(K-L*A)*B*(K-L*B) := by
  grind

-- A common squarefree kernel gives a positive binary norm equation.
theorem normClassIdentity (B K L d t : R)
    (h : B*(K-L*B)=d*t*t) :
    (K-2*L*B)^2+(L*d)*(2*t)^2=K^2 := by
  grind

-- Orthogonal coordinates on an integral-metric shell convert the
-- intersection of a sphere and a plane to another binary norm equation.
theorem shellNorm (A U W B C X Y : R)
    (h : A*U*W*B=U*W*C*C+A*W*X*X+A*U*Y*Y) :
    (A*W*X)^2+(A*A*U*W)*Y^2 = A*U*W*W*(A*B-C*C) := by
  grind

end ArithmeticGrid127

#print axioms ArithmeticGrid127.discriminantIdentity
#print axioms ArithmeticGrid127.normClassIdentity
#print axioms ArithmeticGrid127.shellNorm
