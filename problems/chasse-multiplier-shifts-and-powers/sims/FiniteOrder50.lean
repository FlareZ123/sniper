import Std

set_option autoImplicit false

namespace FiniteOrder50

-- The cleared logarithmic-derivative comparison used in the
-- order-reduction theorem. F = f + R and F' = f' + R'.
theorem logarithmicDerivativeComparison (f F R fp Fp Rp Lf LF : Rat)
    (hF : F = f+R) (hFp : Fp = fp+Rp)
    (hf : fp = f*Lf) (hFlog : Fp = F*LF) :
    f*(LF-Lf) = Rp-R*LF := by grind

-- A finite geometric sum identity, with no division, at arbitrary
-- canonical product genus. This is the general telescoping core of
-- the E_p logarithmic derivative formula.
def geom (z r : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => r * geom z r n + z^n

theorem canonicalTelescoping (z r : Rat) (n : Nat) :
    r^n + (z-r)*geom z r n = z^n := by
  induction n with
  | zero => simp [geom] <;> grind
  | succ n ih =>
    simp only [geom, Rat.pow_succ]
    grind

-- A highest shift of a pole with minimal real part is isolated
-- from all lower shifts, including when some poles share that
-- minimal real part. Parameters are rational proxies for real parts.
theorem extremalPole (a b : Rat) (j J : Nat)
    (hab : a <= b) (hj : j < J) : a - (J : Rat) < b - (j : Rat) := by
  have hcast : (j : Rat) < (J : Rat) := by exact_mod_cast hj
  grind

-- For the Cayley map from Im z > Y, its denominator square minus
-- numerator square is exactly 4 times the two positive heights.
theorem cayleyDifference (x u y v Y : Rat) :
    (x-u)^2+(y+v-2*Y)^2 - ((x-u)^2+(y-v)^2) = 4*(y-Y)*(v-Y) := by grind

end FiniteOrder50

#print axioms FiniteOrder50.logarithmicDerivativeComparison
#print axioms FiniteOrder50.canonicalTelescoping
#print axioms FiniteOrder50.extremalPole
#print axioms FiniteOrder50.cayleyDifference
