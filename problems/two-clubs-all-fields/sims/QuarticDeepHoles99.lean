import Lean
open Lean.Grind

/-! Algebraic certificate for the quartic-carrier missing-syndrome count.
The companion proof uses the field trace and projective plane geometry to
reduce to these 2 by 2 matrix pencils. Counting in actual finite fields and
trace-form structure are proved analytically and independently enumerated. -/
namespace QuarticDeepHoles99

variable {K : Type} [Field K]

-- A rank-one matrix with specified nonzero alternating component has both
-- factors supported on the corresponding plane (basis chosen so it is xy).
theorem supportPlane (a b c u v w : K)
    (h1 : a*w-c*u=0) (h2 : b*w-c*v=0)
    (h3 : a*v-b*u≠0) : c=0 ∧ w=0 := by
  have hc : c*(a*v-b*u)=0 := by grind
  have hw : w*(a*v-b*u)=0 := by grind
  grind

-- Completing the square for A+tH, H=diag(h1,h2), with alternating
-- displacement delta. This is characteristic-free as an identity.
theorem oddDiscriminantIdentity (a b d delta h1 h2 t : K) :
    4*h1*h2*((a+t*h1)*(d+t*h2)-b*(b-delta)) =
      (a*h2+d*h1+2*h1*h2*t)^2-
       ((a*h2-d*h1)^2+h1*h2*(2*b-delta)^2-h1*h2*delta^2) := by
  grind

-- Over odd characteristic with invertible H, a rank-one representative
-- exists exactly when the discriminant numerator is a square (zero allowed).
theorem oddRootCriterion (a b d delta h1 h2 : K)
    (h1n : h1≠0) (h2n : h2≠0) (hodd : (2:K)≠0) :
    (∃ t : K, (a+t*h1)*(d+t*h2)-b*(b-delta)=0) ↔
    (∃ u : K, u^2=(a*h2-d*h1)^2+h1*h2*(2*b-delta)^2-h1*h2*delta^2) := by
  have hh : 2*h1*h2 ≠ 0 := by grind
  have h4 : 4*h1*h2 ≠ 0 := by
    have he : (4:K)*h1*h2 = 2*(2*h1*h2) := by grind
    rw [he]
    intro hz
    have hi := Field.mul_inv_cancel hodd
    have hj := Field.mul_inv_cancel hh
    have hprod : (2*(2*h1*h2))*((2:K)⁻¹*(2*h1*h2)⁻¹)=1 := by
      calc
        _ = (2*(2:K)⁻¹)*((2*h1*h2)*(2*h1*h2)⁻¹) := by grind
        _ = 1 := by rw [hi,hj]; grind
    rw [hz] at hprod
    grind
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨a*h2+d*h1+2*h1*h2*t,?_⟩
    have he := oddDiscriminantIdentity a b d delta h1 h2 t
    rw [ht] at he
    grind
  · rintro ⟨u,hu⟩
    let t := (u-a*h2-d*h1)/(2*h1*h2)
    have hmul : 2*h1*h2*t = u-a*h2-d*h1 := by
      dsimp [t]
      grind
    have he := oddDiscriminantIdentity a b d delta h1 h2 t
    have he' : a*h2+d*h1+2*h1*h2*t=u := by grind
    rw [he',hu] at he
    refine ⟨t,?_⟩
    grind

-- Even characteristic, alternating invertible H. The pencil determinant
-- reduces to an Artin-Schreier equation with denominator delta^2.
theorem alternatingEvenRoot (a b d delta : K) (hn : delta≠0)
    (hchar : (2:K)=0) :
    (∃ t : K, a*d-(b+t)*(b+delta+t)=0) ↔
    (∃ u : K, u^2+u=a*d/delta^2) := by
  have hn2 : delta^2 ≠ 0 := by grind
  constructor
  · rintro ⟨t,ht⟩
    let u := (b+t)/delta
    refine ⟨u,?_⟩
    have hu : delta*u=b+t := by dsimp [u]; grind
    have he : delta^2*(u^2+u)=a*d := by grind
    grind
  · rintro ⟨u,hu⟩
    let t := delta*u-b
    have he : delta^2*(u^2+u)=a*d := by grind
    refine ⟨t,?_⟩
    dsimp [t]
    grind

-- Even characteristic, diagonal H=I. Modulo scalar shifts use d=0;
-- the remaining coordinates are s=a+d and b.
theorem diagonalEvenIdentity (a b d delta t : K) (hchar : (2:K)=0) :
    (a+t)*(d+t)-b*(b+delta) =
      (t+d)^2+(a+d)*(t+d)+b^2+delta*b := by
  grind

theorem diagonalEvenRoot (s b delta : K) (hs : s≠0)
    (hchar : (2:K)=0) :
    (∃ t : K, t^2+s*t+b^2+delta*b=0) ↔
    (∃ u : K, u^2+u=(b^2+delta*b)/s^2) := by
  have hs2 : s^2 ≠ 0 := by grind
  constructor
  · rintro ⟨t,ht⟩
    let u := t/s
    have hu : s*u=t := by dsimp [u]; grind
    have he : s^2*(u^2+u)=b^2+delta*b := by grind
    refine ⟨u,?_⟩
    grind
  · rintro ⟨u,hu⟩
    have he : s^2*(u^2+u)=b^2+delta*b := by grind
    exact ⟨s*u,by grind⟩

-- The zero-trace coefficient case always has a root over a perfect
-- characteristic-two field (represented here by surjectivity of squaring).
theorem diagonalEvenZeroTrace (b delta : K) (hchar : (2:K)=0)
    (hperfect : ∀ x : K, ∃ t : K, t^2=x) :
    ∃ t : K, t^2+b^2+delta*b=0 := by
  obtain ⟨t,ht⟩ := hperfect (b^2+delta*b)
  exact ⟨t,by grind⟩

-- In characteristic two the trace obstruction of the normalized diagonal
-- pencil is exactly a linear functional in b. The hypotheses are the
-- standard additive and Frobenius-invariance properties of absolute trace.
theorem diagonalEvenTrace (s b delta : K) (hs : s≠0)
    (trace : K → K) (hadd : ∀ x y, trace (x+y)=trace x+trace y)
    (hsq : ∀ x, trace (x^2)=trace x) :
    trace ((b^2+delta*b)/s^2)=trace ((s+delta)*b/s^2) := by
  have hs2 : s^2 ≠ 0 := by grind
  have h1 : (b^2+delta*b)/s^2=(b/s)^2+delta*b/s^2 := by grind
  have h2 : (s+delta)*b/s^2=b/s+delta*b/s^2 := by grind
  rw [h1,h2,hadd,hadd,hsq]

-- Counting the trace-zero square roots via a hyperbolic plane and an
-- anisotropic two-space (odd characteristic): all factors kept integral.
theorem traceZeroSquareCount (q : Int) :
    (2*q-1)+(q^2-1)*(q-1)-1=(q-1)*(q^2+1) := by grind

-- Both odd and even characteristic calculations simplify to the SAME count.
-- Four times the odd count (two halves arise from square classes and norms).
theorem oddTotal (q : Int) :
    (q-1)*((q+1)^2*(q-1)^2+(q^2+1)*(q^2-2*q-1)) =
      2*q*(q-1)*(q^3-q^2-q-1) := by grind

-- Twice the even count (one alternating plane, q^2+q nonalternating planes).
theorem evenTotal (q : Int) :
    (q-1)*(q*(q-1)+(q^2+q)*q*(q-2)) =
      q*(q-1)*(q^3-q^2-q-1) := by grind

-- The expression is strictly positive in every field order q>=2.
theorem quarticCountPositive (q : Int) (hq : 2≤q) : 0<q^3-q^2-q-1 := by
  have h : q^3-q^2-q-1 = (q-2)*(q^2+q+1)+1 := by grind
  have h1 : 0≤q-2 := by omega
  have hq0 : 0≤q := by omega
  have hs : 0≤q*q := Int.mul_nonneg hq0 hq0
  have he : q^2=q*q := by grind
  have h2 : 0≤q^2+q+1 := by omega
  have hh := Int.mul_nonneg h1 h2
  omega

#print axioms supportPlane
#print axioms oddDiscriminantIdentity
#print axioms oddRootCriterion
#print axioms alternatingEvenRoot
#print axioms diagonalEvenIdentity
#print axioms diagonalEvenRoot
#print axioms diagonalEvenZeroTrace
#print axioms diagonalEvenTrace
#print axioms traceZeroSquareCount
#print axioms oddTotal
#print axioms evenTotal
#print axioms quarticCountPositive
end QuarticDeepHoles99
