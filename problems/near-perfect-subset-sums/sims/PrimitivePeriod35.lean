import Std

theorem numeratorIdentity (c t d h j q ell : Int)
    (hm : h*q = 2*c*t*d+c+2-j)
    (hc : h+j = c+2+2*d*ell) :
    h*(q-1) = 2*d*(c*t-ell) := by
  grind

theorem numeratorDivisor (c t d h j q ell k : Int)
    (hd : d > 0)
    (hm : h*q = 2*c*t*d+c+2-j)
    (hc : h+j = c+2+2*d*ell)
    (hq : q = 1+2*d*k) : h*k = c*t-ell := by
  have hh := numeratorIdentity c t d h j q ell hm hc
  have he : 2*d*(h*k-(c*t-ell)) = 0 := by grind
  rcases Int.mul_eq_zero.mp he with hz | hz
  · omega
  · omega

theorem shortNumeratorCongruence (d R h j ell : Int)
    (hd : d > R) (hR : R >= 3)
    (hh : 1 <= h ∧ h <= R) (hj : 0 <= j ∧ j < R)
    (hc : h+j = 3+2*d*ell) : h+j = 3 := by
  have hdpos : 0 < 2*d := by omega
  by_cases he : ell=0
  · simpa [he] using hc
  · have hs : ell <= -1 ∨ ell >= 1 := by omega
    rcases hs with hs | hs
    · have hmul := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt hdpos)
      have hn : 2*d*ell <= -(2*d) := by simpa using hmul
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt hdpos)
      have hn : 2*d <= 2*d*ell := by simpa using hmul
      omega

theorem radiusPolynomialBounds (R : Int) (hR : R >= 3) :
    (0 < 3*R-2 ∧ 3*R-2 <= 2*R^2) ∧
    (0 < 3*R-4 ∧ 3*R-4 <= 2*R^2) ∧
    (0 < 2*R^2-3*R+2 ∧ 2*R^2-3*R+2 <= 2*R^2) ∧
    (0 < 2*R^2-5*R+4 ∧ 2*R^2-5*R+4 <= 2*R^2) := by
  have hr0 : 0 <= R := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hR hr0
  have hsq : R^2 = R*R := by simp [Int.pow_succ]
  rw [hsq]
  omega

theorem positiveDivisorBound (p x U : Int) (hp : p > 0)
    (hx : 0 < x ∧ x <= U) (hd : p ∣ x) : p <= U := by
  obtain ⟨k,hk⟩ := hd
  have hkpos : k > 0 := by
    apply Classical.byContradiction
    intro h
    have hn : k <= 0 := by omega
    have hm := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hp) hn
    omega
  have hmul := Int.mul_le_mul_of_nonneg_left (show 1 <= k by omega) (Int.le_of_lt hp)
  omega

def geomSigma : Nat → Int
  | 0 => 0
  | n+1 => geomSigma n + (-2)^n

theorem geomSigmaIdentity (n : Nat) : 3*geomSigma n = 1-(-2)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [geomSigma, Int.pow_succ]
    omega

theorem fullPeriodPrimaryTooLarge (q e Q d : Int)
    (hQ : Q >= 5) (hq : q >= 2*e+1) (hd : d=e*Q) :
    q*Q > 2*d+3 := by
  have hm := Int.mul_le_mul_of_nonneg_right hq (show 0 <= Q by omega)
  grind

theorem threeCosetCount (k : Nat) : k+3 <= 3^(k+1) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

#print axioms numeratorIdentity
#print axioms numeratorDivisor
#print axioms shortNumeratorCongruence
#print axioms radiusPolynomialBounds
#print axioms positiveDivisorBound
#print axioms geomSigmaIdentity
#print axioms fullPeriodPrimaryTooLarge
#print axioms threeCosetCount
