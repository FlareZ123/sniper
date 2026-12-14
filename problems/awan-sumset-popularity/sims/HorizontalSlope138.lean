import Std

namespace HorizontalSlope138

-- Logarithms of positive dyadic scales.  The rho=0 and rho=1
-- inequalities imply the full real 0 <= rho <= 1 claim by affinity.
theorem oneRow0 (A B L : Int) (_a0 : 0 <= A) (_b0 : 0 <= B)
    (aL : A <= L) (bL : B <= L) :
    3*A + 3*B - L - min A B <= 4*L := by
  omega

theorem oneRow1 (A B L : Int) (_a0 : 0 <= A) (_b0 : 0 <= B)
    (aL : A <= L) (bL : B <= L) :
    3*A + 3*B - L - 2*min A B <= 3*L := by
  omega

theorem stableRow0 (A B L : Int) (_a0 : 0 <= A) (_b0 : 0 <= B)
    (aL : A <= L) (bL : B <= L) :
    3*A + 2*B - L - min A B <= 3*L := by
  omega

theorem stableRow1 (A B L : Int) (_a0 : 0 <= A) (_b0 : 0 <= B)
    (aL : A <= L) (bL : B <= L) :
    3*A + 2*B - L - 2*min A B <= 2*L := by
  omega

theorem twoRow0 (A B M L : Int) (_a0 : 0 <= A) (_b0 : 0 <= B)
    (_m0 : 0 <= M) (aL : A <= L) (bL : B <= L) (mL : M <= L) :
    3*A + 3*B + M - 2*L - 2*min (min A B) (min B M)
      - max (min A B) (min B M) <= 3*L := by
  omega

theorem twoRow1 (A B M L : Int) (_a0 : 0 <= A) (_b0 : 0 <= B)
    (_m0 : 0 <= M) (aL : A <= L) (bL : B <= L) (mL : M <= L) :
    3*A + 3*B + M - 2*L - 2*min (min A B) (min B M)
      - 2*max (min A B) (min B M) <= 2*L := by
  omega

theorem slopeBox (A B M : Int) :
    max (min A B) (min B M) <= B := by
  omega

theorem earlyCrossing (h U V W : Int)
    (margin : U <= h-V) (omitted : h-U < W) : V < W := by
  omega

theorem allDiagonalsOmitted (h U V W : Int)
    (margin : h-V < U) (increasing : V <= W) : h < U+W := by
  omega

theorem earlyMaskExponent (t r L : Int) (tL : t <= L) (rL : r <= L) :
    3*t+r-L-2*t <= L := by omega

theorem fixedDiagonalExponent (r L : Int) (rL : r <= L) :
    2*r-L <= L := by omega

-- Integer triangular coordinate pivots.  S=epsilon*x+c and
-- W=eta*y+a*x+b are independent coordinates if both signs are units.
theorem triangularPivot (x y x' y' a b c e f : Int)
    (he : e = 1 ∨ e = -1) (hf : f = 1 ∨ f = -1)
    (hs : e*x+c = e*x'+c)
    (hw : f*y+a*x+b = f*y'+a*x'+b) : x = x' ∧ y = y' := by
  have hx : x=x' := by
    rcases he with h|h <;> subst e <;> omega
  subst x'
  have hy : y=y' := by
    rcases hf with h|h <;> subst f <;> omega
  exact ⟨rfl,hy⟩

#print axioms oneRow0
#print axioms oneRow1
#print axioms stableRow0
#print axioms stableRow1
#print axioms twoRow0
#print axioms twoRow1
#print axioms slopeBox
#print axioms earlyCrossing
#print axioms allDiagonalsOmitted
#print axioms earlyMaskExponent
#print axioms fixedDiagonalExponent
#print axioms triangularPivot

end HorizontalSlope138
