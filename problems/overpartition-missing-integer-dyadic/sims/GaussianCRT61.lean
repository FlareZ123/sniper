import Std

namespace GaussianCRT61

/-- The factor-pair coordinates preserve the Gaussian norm. -/
theorem gaussian_norm (a b c d : Int) :
    (a*c-b*d)^2+(a*d+b*c)^2 = (a*c+b*d)^2+(a*d-b*c)^2 := by
  grind

/-- Scaling to the one-variable CRT coordinate. -/
theorem scaled_coordinates (a b c d L A C m H p : Int)
    (ha : a=L*A) (hc : c=L*C) (hm : m=A*C)
    (hp : p=C*b) (hd : A*d=H-p) :
    m*(a*c-b*d)=(L*m)^2-p*(H-p) ∧
    m*(a*c+b*d)=(L*m)^2+p*(H-p) ∧
    m*(a*d-b*c)=L*m*(H-2*p) := by
  constructor
  · grind
  constructor <;> grind

/-- Exact discriminant identity underlying every strict quadratic interval. -/
theorem discriminant (A B C p : Int) :
    4*A*(-A*p*p+B*p+C) = B*B+4*A*C-(2*A*p-B)^2 := by
  grind

/-- Three strict inequalities give the two angular-cone indicators; the
    last two are mutually exclusive when the original positive b is nonzero. -/
theorem weights (D P Y : Int) (h : 0 < D-P) :
    (D+P+Y > 2*(D-P) ↔ 3*P+Y-D > 0) ∧
    (D+P-Y > 2*(D-P) ↔ 3*P-Y-D > 0) ∧
    (Y-(D+P) > 2*(D-P) ↔ P+Y-3*D > 0) ∧
    ¬ (3*P-Y-D > 0 ∧ P+Y-3*D > 0) := by
  omega

/-- Integer nearest-integer parity is recoverable from a doubled floor
    plus its 0/1 carry. -/
theorem carry_parity (q c : Int) (hc : 0 ≤ c ∧ c ≤ 1) :
    ((2*q+c)%4)/2 = q%2 := by
  omega

end GaussianCRT61
