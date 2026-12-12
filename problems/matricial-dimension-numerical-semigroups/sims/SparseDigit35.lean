import Std

namespace SparseDigit35
open Lean.Grind
variable {K : Type}
section Ring
variable [CommRing K]

-- Coordinates ordered by the nine reflected-gap exponents.
structure Sparse (K : Type) where
  z0 : K
  z7 : K
  z39 : K
  z40 : K
  z46 : K
  z47 : K
  z54 : K
  z78 : K
  z79 : K

def prod (a b c e n0 n7 n39 p39 p40 : K) : Sparse K :=
  ⟨n0,n7,n39-a*n0-p39,-b*n0-p40,-a*n7-c*p39,
    -b*n7-c*p40,0,-a*n39-e*p39,-b*n39-e*p40⟩

-- The coefficient coordinates of b*c^2*D^3 Z in K[X]/G,
-- expressed in the basis 1,D,D^2,D^3, D=a+bX.
def r0 (a _b _c e : K) (z : Sparse K) : K := -a*e^2*z.z54
def r1 (a b c e : K) (z : Sparse K) : K :=
  -b*c*e*z.z46+c*a*e*z.z47+(e^2-2*a*e)*z.z54+b*c^2*z.z78-a*c^2*z.z79
def r2 (a b c e : K) (z : Sparse K) : K :=
  -b*c*e*z.z7+b*c^2*z.z39-a*c^2*z.z40-b*c*z.z46-
    c*(e-a)*z.z47+(2*e-a)*z.z54+c^2*z.z79
def r3 (_a b c _e : K) (z : Sparse K) : K :=
  b*c^2*z.z0-b*c*z.z7+c^2*z.z40-c*z.z47+z.z54

theorem kernel_expansion (a b c e D : K) (z : Sparse K) :
  r0 a b c e z + r1 a b c e z*D + r2 a b c e z*D^2 + r3 a b c e z*D^3 =
  b*c^2*D^3*z.z0-b*c*(D+e)*D^2*z.z7+b*c^2*D^2*z.z39+
  c^2*(D-a)*D^2*z.z40-b*c*(D+e)*D*z.z46-c*(D-a)*(D+e)*D*z.z47+
  (D-a)*(D+e)^2*z.z54+b*c^2*D*z.z78+c^2*(D-a)*D*z.z79 := by
  unfold r0 r1 r2 r3
  grind

theorem prod_kernel (a b c e n0 n7 n39 p39 p40 : K) :
  r0 a b c e (prod a b c e n0 n7 n39 p39 p40)=0 ∧
  r1 a b c e (prod a b c e n0 n7 n39 p39 p40)=0 ∧
  r2 a b c e (prod a b c e n0 n7 n39 p39 p40)=0 ∧
  r3 a b c e (prod a b c e n0 n7 n39 p39 p40)=0 := by
  simp [prod,r0,r1,r2,r3]
  grind

-- This theorem holds in the actual quotient ring, which need not be a
-- field. The hypotheses are precisely P=0 and N=0, with D=a+bX.
theorem quotient_kernel (a b c e x D : K) (z : Sparse K)
    (hD : D=a+b*x) (hP : D*x^39=1) (hN : 1+c*x^7+e*x^39=0) :
    b*c^2*D^3*(z.z0+z.z7*x^7+z.z39*x^39+z.z40*x^40+
        z.z46*x^46+z.z47*x^47+z.z54*x^54+z.z78*x^78+z.z79*x^79) =
      r0 a b c e z + r1 a b c e z*D + r2 a b c e z*D^2 + r3 a b c e z*D^3 := by
  have hbx : b*x=D-a := by
    rw [hD]
    clear hD hP hN
    grind
  have h7 : c*D*x^7=-(D+e) := by
    calc
      _ = D*(1+c*x^7+e*x^39)-D-e*(D*x^39) := by
        clear hD hP hN hbx
        grind
      _ = _ := by
        rw [hN,hP]
        clear hD hP hN hbx
        grind
  have h39 : b*c^2*D^3*x^39=b*c^2*D^2 := by
    calc
      _ = b*c^2*D^2*(D*x^39) := by
        clear hD hP hN hbx h7
        grind
      _ = _ := by
        rw [hP]
        clear hD hP hN hbx h7
        grind
  have h40 : b*c^2*D^3*x^40=c^2*(D-a)*D^2 := by
    calc
      _ = c^2*(b*x)*D^2*(D*x^39) := by grind
      _ = _ := by rw [hbx,hP]; grind
  have h46 : b*c^2*D^3*x^46= -b*c*(D+e)*D := by
    calc
      _ = b*c*D*(D*x^39)*(c*D*x^7) := by grind
      _ = _ := by rw [hP,h7]; grind
  have h47 : b*c^2*D^3*x^47= -c*(D-a)*(D+e)*D := by
    calc
      _ = c*(b*x)*D*(D*x^39)*(c*D*x^7) := by grind
      _ = _ := by rw [hbx,hP,h7]; grind
  have h54 : b*c^2*D^3*x^54=(D-a)*(D+e)^2 := by
    calc
      _ = (b*x)*(D*x^39)*(c*D*x^7)^2 := by grind
      _ = _ := by rw [hbx,hP,h7]; grind
  have h78 : b*c^2*D^3*x^78=b*c^2*D := by
    calc
      _ = b*c^2*D*(D*x^39)^2 := by grind
      _ = _ := by rw [hP]; grind
  have h79 : b*c^2*D^3*x^79=c^2*(D-a)*D := by
    calc
      _ = c^2*(b*x)*D*(D*x^39)^2 := by grind
      _ = _ := by rw [hbx,hP]; grind
  have hs7 : b*c^2*D^3*x^7= -b*c*(D+e)*D^2 := by
    calc
      _ = b*c*D^2*(c*D*x^7) := by grind
      _ = _ := by rw [h7]; grind
  rw [kernel_expansion]
  calc
    _ = b*c^2*D^3*z.z0+(b*c^2*D^3*x^7)*z.z7+
        (b*c^2*D^3*x^39)*z.z39+(b*c^2*D^3*x^40)*z.z40+
        (b*c^2*D^3*x^46)*z.z46+(b*c^2*D^3*x^47)*z.z47+
        (b*c^2*D^3*x^54)*z.z54+(b*c^2*D^3*x^78)*z.z78+
        (b*c^2*D^3*x^79)*z.z79 := by grind
    _ = _ := by rw [hs7,h39,h40,h46,h47,h54,h78,h79]; grind

end Ring
variable [Field K]

theorem correction (a b c e : K) (ha : a≠0) (hb : b≠0) (hc : c≠0) (he : e≠0)
    (z : Sparse K) (h0 : r0 a b c e z=0) (h1 : r1 a b c e z=0)
    (h2 : r2 a b c e z=0) (h3 : r3 a b c e z=0) :
    ∃ n0 n7 n39 p39 p40, z=prod a b c e n0 n7 n39 p39 p40 := by
  let p39 := -(z.z46+a*z.z7)*c⁻¹
  let p40 := -b*z.z0-z.z40
  let n39 := z.z39+a*z.z0+p39
  have hci : c*c⁻¹=1 := Field.mul_inv_cancel hc
  have hp39 : c*p39=-(z.z46+a*z.z7) := by dsimp [p39]; grind
  have hp40 : p40=-b*z.z0-z.z40 := rfl
  have hn39 : n39=z.z39+a*z.z0+p39 := rfl
  have h54 : z.z54=0 := by
    unfold r0 at h0
    have hz : (a*e^2)*z.z54=0 := by grind
    rcases Field.of_mul_eq_zero hz with h | h
    · rcases Field.of_mul_eq_zero h with h | h
      · contradiction
      · exact False.elim (he (Field.of_pow_eq_zero e 2 h))
    · exact h
  have h47 : z.z47=-b*z.z7-c*p40 := by
    unfold r3 at h3
    have hz : c*(z.z47+b*z.z7+c*p40)=0 := by grind
    rcases Field.of_mul_eq_zero hz with h | h
    · contradiction
    · grind
  have h79 : z.z79=-b*n39-e*p40 := by
    unfold r2 at h2
    have hz : c^2*(z.z79+b*n39+e*p40)=0 := by grind
    rcases Field.of_mul_eq_zero hz with h | h
    · exact False.elim (hc (Field.of_pow_eq_zero c 2 h))
    · grind
  have h78 : z.z78=-a*n39-e*p39 := by
    unfold r1 at h1
    have hz : (b*c^2)*(z.z78+a*n39+e*p39)=0 := by
      rw [h54,h47,h79] at h1
      have hf : -b*c*e*(z.z46+a*z.z7)+b*c^2*(z.z78+a*n39)=0 := by
        clear h0 h2 h3 hci hp39 hp40 hn39 h54 h47 h79 ha hb hc he
        grind
      have hg : z.z46+a*z.z7=-(c*p39) := by grind
      rw [hg] at hf
      clear h0 h1 h2 h3 hci hp39 hp40 hn39 h54 h47 h79 hg ha hb hc he
      grind
    rcases Field.of_mul_eq_zero hz with h | h
    · rcases Field.of_mul_eq_zero h with h | h
      · contradiction
      · exact False.elim (hc (Field.of_pow_eq_zero c 2 h))
    · grind
  refine ⟨z.z0,z.z7,n39,p39,p40,?_⟩
  cases z
  simp [prod] at *
  congr 1 <;> grind

#print axioms kernel_expansion
#print axioms prod_kernel
#print axioms quotient_kernel
#print axioms correction
end SparseDigit35

namespace Exceptional4135
open Lean.Grind
open SparseDigit35

-- Teichmueller root lifts mod 41^2 and the numerator digits.
-- The derivative target is -P'(r)*N(t)/41, evaluated modulo 41.
def P (t : Int) : Int := 1-t^40
def N (t : Int) : Int := 1+t^7+8*t^39
def target (r t : Int) : Int := (40*r^39*(N t / 41)) % 41

theorem root_digits :
    ∀ (r t h : Int), (r,t,h) ∈ ([(15,1368,30),(17,509,16),(23,761,5),(32,1303,32)] : List (Int × Int × Int)) →
      t%41=r ∧ P t%1681=0 ∧ N t%41=0 ∧ target r t=h := by
  intro r t h hm
  simp at hm
  rcases hm with h1 | h2 | h3 | h4 <;> rcases (by assumption : _ ∧ _ ∧ _) with ⟨rfl,rfl,rfl⟩ <;> decide

variable {K : Type} [Field K] [IsCharP K 41]

def deriv (r : K) (z : Sparse K) : K :=
    7*r^6*z.z7+39*r^38*z.z39+40*r^39*z.z40+46*r^45*z.z46+
    47*r^46*z.z47+54*r^53*z.z54+78*r^77*z.z78+79*r^78*z.z79

-- The exact derivative row dependence (all nine coordinates, no constraints on them).
theorem derivative_dependence (z : Sparse K) :
    16*deriv 15 z+14*deriv 17 z+19*deriv 23 z+deriv 32 z=0 := by
  unfold deriv
  grind

theorem no_lift (z : Sparse K) (h15 : deriv 15 z=30) (h17 : deriv 17 z=16)
    (h23 : deriv 23 z=5) (h32 : deriv 32 z=32) : False := by
  have h := derivative_dependence z
  rw [h15,h17,h23,h32] at h
  grind

#print axioms root_digits
#print axioms derivative_dependence
#print axioms no_lift
end Exceptional4135
