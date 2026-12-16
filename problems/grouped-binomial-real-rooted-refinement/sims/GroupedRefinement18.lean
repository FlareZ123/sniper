import Std

/-! Exact scalar identities used in the grouped-binomial disproof.
This is not a formalization of the compactness, complex analysis or Laplace transform. -/
namespace GroupedRefinement18

-- Numerator of the logarithmic derivative of the positive product ratio.
theorem logarithmicDerivativeNumerator (u : Rat) :
    324 * (u + 2) * (1 - 4*u)
      - 256 * (3 + 4*u) * (1 - 4*u)
      + 20 * (3 + 4*u) * (u + 2) = 2880*u*u := by
  grind

-- The rational scale 2 and 3 product factors.
theorem scaleTwoNumerator (t : Rat) :
    2*(1+2*t)*(1+t/2) = 2*(1+t)*(1+t)+t := by
  grind

theorem scaleThreeNumerator (t : Rat) :
    3*(1+3*t)*(1+t/3) = 3*(1+t)*(1+t)+4*t := by
  grind

theorem negativeAxisSquare (t : Rat) :
    (1-t)*(1-t) = (1+t)*(1+t)-4*t := by
  grind

-- Algebraic exponents of the product inequality, including monomial factors.
theorem exponentBalance : (360 : Int) - 2*256 + 2*81 = 10 := by decide

-- Rational bracket for cube roots: the positive-axis growth gain is >1.
-- 2^(1/3) ∈ (125992/100000,125993/100000),
-- 3^(1/3) ∈ (144224/100000,144225/100000).
-- For lower bounds of a^2+a^-2 use lower bracket for a^2 and upper for a^-2;
-- reverse for upper bounds. These entirely rational inequalities are exact.
def aLo : Rat := 125992/100000
def aHi : Rat := 125993/100000
def bLo : Rat := 144224/100000
def bHi : Rat := 144225/100000

theorem rootBrackets :
    aLo^3 < 2 ∧ 2 < aHi^3 ∧ bLo^3 < 3 ∧ 3 < bHi^3 := by
  unfold aLo aHi bLo bHi
  grind

theorem strictGain :
    (256/10 : Rat)*(aLo^2 + 1/aHi^2 - 2) -
      (81/10 : Rat)*(bHi^2 + 1/bLo^2 - 2) > 1 := by
  unfold aLo aHi bLo bHi
  grind

-- Exponents in the residue-class scaling and Laplace transform.
theorem scaledIndex (p q k : Nat) (hq : q > 0) :
    p*(q*k+q-1+1) = q*(p*(k+1)) := by
  have h : q*k+q-1+1=q*k+q := by omega
  rw [h]
  grind

-- For q<p<2q any common divisor is small enough that the final
-- d rotated poles all lie in the open right half-plane.
theorem commonDivisorSmall (p q d : Nat) (hqp : q < p) (hpq : p < 2*q)
    (hdp : d ∣ p) (hdq : d ∣ q) : 2*d < p := by
  have hdiff : d ∣ p-q := Nat.dvd_sub hdp hdq
  have hpos : 0 < p-q := by omega
  have hbound := Nat.le_of_dvd hpos hdiff
  omega

theorem gcdSmall (p q : Nat) (hqp : q < p) (hpq : p < 2*q) :
    2*(p.gcd q) < p :=
  commonDivisorSmall p q (p.gcd q) hqp hpq
    (Nat.gcd_dvd_left p q) (Nat.gcd_dvd_right p q)

-- If p=d*m, q=d*l with coprime m,l, the zero geometric-filter
-- multipliers are exactly multiples of m that are not multiples of p.
theorem filterDivisibility (d m l n : Nat) (hd : 0 < d)
    (hc : Nat.Coprime m l) : (d*m ∣ (d*l)*n) ↔ m ∣ n := by
  rw [Nat.mul_assoc, Nat.mul_dvd_mul_iff_left hd]
  constructor
  · exact hc.dvd_of_dvd_mul_left
  · intro hn
    exact Nat.dvd_trans hn (Nat.dvd_mul_left n l)

#print axioms logarithmicDerivativeNumerator
#print axioms scaleTwoNumerator
#print axioms scaleThreeNumerator
#print axioms negativeAxisSquare
#print axioms exponentBalance
#print axioms rootBrackets
#print axioms strictGain
#print axioms scaledIndex
#print axioms commonDivisorSmall
#print axioms gcdSmall
#print axioms filterDivisibility
end GroupedRefinement18
