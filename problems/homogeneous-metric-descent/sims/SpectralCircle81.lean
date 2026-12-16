import Std

namespace SpectralCircle81

-- The Lie-bracket step in the Levi reconstruction: a faithful operator
-- representation and a conjugating bijection force the induced label map to
-- preserve the Lie bracket. We use subtraction pointwise, without assuming
-- a particular choice of coordinates or handedness of quaternion units.
theorem faithful_bracket_transport {E V : Type} [Sub V]
    (br : E → E → E) (J : E → V → V) (a : E → E) (F : V → V)
    (faithful : ∀ x y, (∀ v, J x v = J y v) → x = y)
    (injF : ∀ v w, F v = F w → v = w)
    (subF : ∀ v w, F (v-w) = F v - F w)
    (comm : ∀ x y v, J (br x y) v = J x (J y v) - J y (J x v))
    (transport : ∀ x v, F (J (a x) v) = J x (F v)) :
    ∀ x y, a (br x y) = br (a x) (a y) := by
  intro x y
  apply faithful
  intro v
  apply injF
  calc
    F (J (a (br x y)) v) = J (br x y) (F v) := transport _ _
    _ = J x (J y (F v)) - J y (J x (F v)) := comm _ _ _
    _ = F (J (a x) (J (a y) v)) - F (J (a y) (J (a x) v)) := by
      rw [transport, transport, transport, transport]
    _ = F (J (a x) (J (a y) v) - J (a y) (J (a x) v)) := (subF _ _).symm
    _ = F (J (br (a x) (a y)) v) := by rw [comm]

-- A commuting distinguished operator forces its label to be fixed, not merely
-- preserved as an unoriented line. This distinguishes rotations from arbitrary
-- orthogonal transformations of the three-dimensional isotropy algebra.
theorem fixed_axis {E V : Type} (J : E → V → V) (a : E → E) (F : V → V)
    (faithful : ∀ x y, (∀ v, J x v = J y v) → x = y)
    (injF : ∀ v w, F v = F w → v = w)
    (transport : ∀ x v, F (J (a x) v) = J x (F v))
    (u : E) (axisComm : ∀ v, F (J u v) = J u (F v)) : a u = u := by
  apply faithful
  intro v
  apply injF
  rw [transport, axisComm]

-- Distinct squared eigenvalues of a blockwise scalar operator force its
-- commuting additive map to preserve both summands. These are precisely the
-- off-diagonal equations after taking the square of a skew form.
-- The scalar ring is Rat here; the written proof uses arbitrary real scalars.
theorem scalar_block_separation (a b p q : Rat) (h : a ≠ b)
    (hp : a*p = b*p) (hq : b*q = a*q) : p = 0 ∧ q = 0 := by
  constructor <;> grind

-- Cleared Ricci eigenvalue gap on the diagonal axial family (a,a,b),
-- before the small nonzero standard cross perturbation.
def ricciNumerator (c d x y z u : Rat) : Rat :=
  2*c*u*(2*y*z-y*y-z*z+x*x) + d*x*y*z*x

theorem axial_gap (c d a b u : Rat) :
    ricciNumerator c d b a a u - ricciNumerator c d a a b u =
      (b-a)*b*(4*c*u+d*a*a) := by
  unfold ricciNumerator
  grind

-- Congruences behind the canonical scalar quotient in the graph-circle
-- stratum. At beta = 2*pi/(2*n), the two diagonal quaternionic phases
-- are e^{-i*s*beta},e^{i*s*beta}; the last equals e^{-i*beta}.
theorem phase_congruences (n : Int) :
    (2*n-1)+1 = 2*n ∧ -(2*n-1) = 1-2*n ∧
      -(2*(n-1))-1 = -(2*n-1) := by omega

-- Fourier isolation for a positive pair of angular frequencies: if the
-- ratio of the Q frequency to the P frequency is not 1,3,5, neither of
-- the cross frequencies coincides with a nonzero E+T frequency 2p,4p.
theorem nonresonance (p q : Int) (hp : 0 < p) (hq : 0 < q)
    (h1 : q ≠ p) (h3 : q ≠ 3*p) (h5 : q ≠ 5*p) :
    p+q ≠ 0 ∧ p-q ≠ 0 ∧
    p+q ≠ 2*p ∧ p+q ≠ 4*p ∧
    p-q ≠ 2*p ∧ p-q ≠ -2*p ∧
    p-q ≠ 4*p ∧ p-q ≠ -4*p ∧
    p+q ≠ p-q ∧ p+q ≠ -(p-q) := by omega

#print axioms faithful_bracket_transport
#print axioms fixed_axis
#print axioms scalar_block_separation
#print axioms axial_gap
#print axioms phase_congruences
#print axioms nonresonance
end SpectralCircle81
