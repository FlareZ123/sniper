import Std

/-!
# Four explicit root-exclusion certificates

These universal integer polynomial identities rule out simultaneous zeros of
P_K and the displayed Phi_40/Phi_60/Phi_120 polynomials.  They are genuine
Bezout identities checked by Lean's ordinary kernel, without native_decide.

The explicit primitive-root bridge proves that the relevant exact orders imply
the displayed polynomials vanish, using polynomial factor identities. External:
Mann's reduction, the trigonometric/root-order translation, and analytic
orientation-persistence claims are not formalized here.
-/

namespace CroftCyclotomicBezout34

open Lean.Grind

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def orientationPolynomial {R : Type} [CommRing R] (K : Nat) (x : R) : R :=
  ((OfNat.ofNat K : R)-2)*(x^(2*K+2)-1) - ((OfNat.ofNat K : R)+2)*(x^(2*K)-x^2) +
    (OfNat.ofNat K : R)*(x^(K+3)-x^(K-1))

def phi40 {R : Type} [CommRing R] (x : R) : R :=
  x^16-x^12+x^8-x^4+1

def phi60 {R : Type} [CommRing R] (x : R) : R :=
  x^16+x^14-x^10-x^8-x^6+x^2+1

def phi120 {R : Type} [CommRing R] (x : R) : R :=
  x^32+x^28-x^20-x^16-x^12+x^4+1

theorem bezout_40_7 {R : Type} [CommRing R] (x : R) :
    (-43*x^14 - 35*x^12 + 43*x^10 + 70*x^8 - 50*x^4 - 13*x^2 + 20)*orientationPolynomial 7 x +
      (215*x^14 - 212*x^12 - 315*x^10 + 126*x^8 + 345*x^6 - 14*x^4 - 245*x^2 + 119)*phi40 x = 19 := by
  unfold orientationPolynomial phi40
  grind

theorem bezout_60_5 {R : Type} [CommRing R] (x : R) :
    (37*x^14 + 115*x^12 + 185*x^10 + 185*x^8 + 128*x^6 + 50*x^4 - 13)*orientationPolynomial 5 x +
      (-111*x^10 + 25*x^8 + 40*x^6 + 14*x^4 + 71*x^2 + 20)*phi60 x = 59 := by
  unfold orientationPolynomial phi60
  grind

theorem bezout_120_9 {R : Type} [CommRing R] (x : R) :
    (269467*x^30 + 429606*x^28 + 901780*x^26 + 1280459*x^24 + 1563210*x^22 + 1742762*x^20 + 1563210*x^18 + 1386722*x^16 + 935055*x^14 + 642132*x^12 + 302742*x^10 + 106263*x^8 - 106263*x^4 - 33275*x^2 - 106263)*orientationPolynomial 9 x +
      (-1886269*x^18 - 43105*x^16 + 299475*x^14 + 999472*x^12 + 417901*x^10 + 130050*x^8 + 232925*x^6 - 342576*x^4 + 935968*x^2 - 35240)*phi120 x = 708601 := by
  unfold orientationPolynomial phi120
  grind

theorem bezout_120_5 {R : Type} [CommRing R] (x : R) :
    (8400*x^30 + 9443*x^28 + 19957*x^26 + 23063*x^24 + 26152*x^22 + 28278*x^20 + 21700*x^18 + 22140*x^16 + 13300*x^14 + 11070*x^12 - 3305*x^8 - 7105*x^6 - 11070*x^4 - 6195*x^2 - 7765)*orientationPolynomial 5 x +
      (-25200*x^10 + 30471*x^8 - 10570*x^6 - 7176*x^4 + 35770*x^2 - 21494)*phi120 x = 1801 := by
  unfold orientationPolynomial phi120
  grind

section CharacteristicZero

variable {R : Type} [CommRing R] [IsCharP R 0]

theorem root_exclusion_40_7 (x : R) (hphi : phi40 x=0) :
    orientationPolynomial 7 x ≠ 0 := by
  intro hp
  have h := bezout_40_7 x
  rw [hphi,hp] at h
  grind

theorem root_exclusion_60_5 (x : R) (hphi : phi60 x=0) :
    orientationPolynomial 5 x ≠ 0 := by
  intro hp
  have h := bezout_60_5 x
  rw [hphi,hp] at h
  grind

theorem root_exclusion_120_9 (x : R) (hphi : phi120 x=0) :
    orientationPolynomial 9 x ≠ 0 := by
  intro hp
  have h := bezout_120_9 x
  rw [hphi,hp] at h
  grind

theorem root_exclusion_120_5 (x : R) (hphi : phi120 x=0) :
    orientationPolynomial 5 x ≠ 0 := by
  intro hp
  have h := bezout_120_5 x
  rw [hphi,hp] at h
  grind

end CharacteristicZero

/-- Literal multiplicative order, without an assumed cyclotomic-root fact. -/
def PrimitiveOrder {R : Type} [CommRing R] (N : Nat) (x : R) : Prop :=
  x^N=1 ∧ ∀ k : Nat, 0<k → k<N → x^k ≠ 1

theorem phi40_factor {R : Type} [CommRing R] (x : R) :
    phi40 x*(x^4+1)=x^20+1 := by
  unfold phi40
  grind

theorem phi60_factor {R : Type} [CommRing R] (x : R) :
    phi60 x*(x^10+1)*(x^6+1)=(x^30+1)*(x^2+1) := by
  unfold phi60
  grind

theorem phi120_factor {R : Type} [CommRing R] (x : R) :
    phi120 x*(x^20+1)*(x^12+1)=(x^60+1)*(x^4+1) := by
  unfold phi120
  grind

section PrimitiveRoots

variable {R : Type} [Field R]

private theorem cancel_left_zero (a b : R) (ha : a ≠ 0) (h : a*b=0) : b=0 := by
  calc
    b = (a⁻¹*a)*b := by rw [Field.inv_mul_cancel ha,Semiring.one_mul]
    _ = a⁻¹*(a*b) := Semiring.mul_assoc _ _ _
    _ = 0 := by rw [h,Semiring.mul_zero]

private theorem cancel_right_zero (a b : R) (hb : b ≠ 0) (h : a*b=0) : a=0 := by
  apply cancel_left_zero b a hb
  grind

private theorem square_one_to_minus_one (a : R) (hs : a*a=1) (ha : a ≠ 1) : a+1=0 := by
  have hprod : (a-1)*(a+1)=0 := by grind
  have hn : a-1 ≠ 0 := by grind
  exact cancel_left_zero (a-1) (a+1) hn hprod

private theorem square_of_minus_one (a : R) (h : a+1=0) : a*a=1 := by
  grind

private theorem half_power_sum_zero (x : R) (k : Nat)
    (h : x^(k+k)=1) (hn : x^k ≠ 1) : x^k+1=0 := by
  apply square_one_to_minus_one (x^k) _ hn
  rw [← Semiring.pow_add]
  exact h

private theorem power_sum_nonzero (x : R) (k : Nat)
    (h : x^(k+k) ≠ 1) : x^k+1 ≠ 0 := by
  intro hz
  apply h
  rw [Semiring.pow_add]
  exact square_of_minus_one (x^k) hz

/-- The order-40 condition itself implies the displayed polynomial vanishes. -/
theorem primitive40_phi (x : R) (hx : PrimitiveOrder 40 x) : phi40 x=0 := by
  have h40 := hx.1
  have h20 := hx.2 20 (by decide) (by decide)
  have h8 := hx.2 8 (by decide) (by decide)
  have hhalf := half_power_sum_zero x 20 h40 h20
  have hsmall := power_sum_nonzero x 4 h8
  have hmul : phi40 x*(x^4+1)=0 := by rw [phi40_factor,hhalf]
  exact cancel_right_zero (phi40 x) (x^4+1) hsmall hmul

theorem primitive60_phi (x : R) (hx : PrimitiveOrder 60 x) : phi60 x=0 := by
  have h60 := hx.1
  have h30 := hx.2 30 (by decide) (by decide)
  have h20 := hx.2 20 (by decide) (by decide)
  have h12 := hx.2 12 (by decide) (by decide)
  have hhalf := half_power_sum_zero x 30 h60 h30
  have hsmall1 := power_sum_nonzero x 10 h20
  have hsmall2 := power_sum_nonzero x 6 h12
  have hmul : phi60 x*(x^10+1)*(x^6+1)=0 := by
    rw [phi60_factor,hhalf,Semiring.zero_mul]
  have hmul1 := cancel_right_zero (phi60 x*(x^10+1)) (x^6+1) hsmall2 hmul
  exact cancel_right_zero (phi60 x) (x^10+1) hsmall1 hmul1

theorem primitive120_phi (x : R) (hx : PrimitiveOrder 120 x) : phi120 x=0 := by
  have h120 := hx.1
  have h60 := hx.2 60 (by decide) (by decide)
  have h40 := hx.2 40 (by decide) (by decide)
  have h24 := hx.2 24 (by decide) (by decide)
  have hhalf := half_power_sum_zero x 60 h120 h60
  have hsmall1 := power_sum_nonzero x 20 h40
  have hsmall2 := power_sum_nonzero x 12 h24
  have hmul : phi120 x*(x^20+1)*(x^12+1)=0 := by
    rw [phi120_factor,hhalf,Semiring.zero_mul]
  have hmul1 := cancel_right_zero (phi120 x*(x^20+1)) (x^12+1) hsmall2 hmul
  exact cancel_right_zero (phi120 x) (x^20+1) hsmall1 hmul1

variable [IsCharP R 0]

theorem primitive40_orientation7_nonzero (x : R) (hx : PrimitiveOrder 40 x) :
    orientationPolynomial 7 x ≠ 0 :=
  root_exclusion_40_7 x (primitive40_phi x hx)

theorem primitive60_orientation5_nonzero (x : R) (hx : PrimitiveOrder 60 x) :
    orientationPolynomial 5 x ≠ 0 :=
  root_exclusion_60_5 x (primitive60_phi x hx)

theorem primitive120_orientation9_nonzero (x : R) (hx : PrimitiveOrder 120 x) :
    orientationPolynomial 9 x ≠ 0 :=
  root_exclusion_120_9 x (primitive120_phi x hx)

theorem primitive120_orientation5_nonzero (x : R) (hx : PrimitiveOrder 120 x) :
    orientationPolynomial 5 x ≠ 0 :=
  root_exclusion_120_5 x (primitive120_phi x hx)

end PrimitiveRoots

end CroftCyclotomicBezout34

#print axioms CroftCyclotomicBezout34.bezout_40_7
#print axioms CroftCyclotomicBezout34.bezout_60_5
#print axioms CroftCyclotomicBezout34.bezout_120_9
#print axioms CroftCyclotomicBezout34.bezout_120_5
#print axioms CroftCyclotomicBezout34.root_exclusion_40_7
#print axioms CroftCyclotomicBezout34.root_exclusion_60_5
#print axioms CroftCyclotomicBezout34.root_exclusion_120_9
#print axioms CroftCyclotomicBezout34.root_exclusion_120_5
#print axioms CroftCyclotomicBezout34.phi40_factor
#print axioms CroftCyclotomicBezout34.phi60_factor
#print axioms CroftCyclotomicBezout34.phi120_factor
#print axioms CroftCyclotomicBezout34.primitive40_phi
#print axioms CroftCyclotomicBezout34.primitive60_phi
#print axioms CroftCyclotomicBezout34.primitive120_phi
#print axioms CroftCyclotomicBezout34.primitive40_orientation7_nonzero
#print axioms CroftCyclotomicBezout34.primitive60_orientation5_nonzero
#print axioms CroftCyclotomicBezout34.primitive120_orientation9_nonzero
#print axioms CroftCyclotomicBezout34.primitive120_orientation5_nonzero
