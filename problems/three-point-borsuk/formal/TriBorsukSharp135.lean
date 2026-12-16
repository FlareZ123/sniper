import Std
open Lean.Grind
open Lean.Grind.OrderedRing
set_option linter.unusedSectionVars false
set_option maxRecDepth 10000

/- Scalar certificates for the sharp square-free convolution induction and
   the 76-coordinate fourth-order Fourier compensation proof. The finite-set
   convolution, spectral theorem, and geometric identification are in prose. -/
namespace TriBorsukSharp135

variable {R : Type} [CommRing R] [LE R] [LT R]
  [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

-- A two-by-two positive semidefinite test, without square roots.
theorem psd2 (a b c u v : R) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hd : 0 ≤ a*c-b*b) : 0 ≤ a*u*u+2*b*u*v+c*v*v := by
  have hsq (z : R) : 0 ≤ z*z := by
    simpa [Semiring.pow_two] using (sq_nonneg (a := z))
  by_cases h : a = 0
  · subst a
    have hb : b = 0 := by
      by_cases hz : b = 0
      · exact hz
      · have hbpos : 0 < b*b := by
          simpa [Semiring.pow_two] using (sq_pos hz)
        grind
    subst b
    have hv := mul_nonneg hc (hsq v)
    have he : (0:R)*u*u+2*0*u*v+c*v*v = c*(v*v) := by grind
    rw [he]
    exact hv
  · have hp : 0 < a := by grind
    have h1 := hsq (a*u+b*v)
    have h2 := mul_nonneg hd (hsq v)
    have h3 : a*(a*u*u+2*b*u*v+c*v*v) =
        (a*u+b*v)*(a*u+b*v)+(a*c-b*b)*(v*v) := by grind
    by_cases hn : 0 ≤ a*u*u+2*b*u*v+c*v*v
    · exact hn
    · have hneg : a*u*u+2*b*u*v+c*v*v < 0 := by grind
      have hbad := mul_neg_of_pos_of_neg hp hneg
      grind

-- At the induction step the normalized squared constants are A,B,C,
-- s=(m-k)/m. The determinant is a perfect square.
theorem determinant_square (A B C s x y : R)
    (h1 : 1-C = A*B*s*s) (h2 : A-C+B = 2*A*B*s) :
    ((1-A)*x*x+(1-C)*y*y)*((1-B)*x*x+y*y)-B*C*x*x*y*y =
      A*B*(x*x-s*(x*x+y*y))*(x*x-s*(x*x+y*y)) := by
  grind

-- Ratios for the convolution induction, with denominator-cleared
-- hypotheses: k,l>0, m>k+l ensure the denominators are nonzero.
variable {F : Type} [Field F] [LE F] [LT F]
  [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]

theorem ratio_identities (m k l A B C s : F)
    (hm : m ≠ 0) (hkl : k+l ≠ 0) (hk : m-k ≠ 0) (hl : m-l ≠ 0)
    (hA : A*(m-k)*(m-l)=m*(m-k-l))
    (hB : B*(k+l)*(m-k)=l*m)
    (hC : C*(k+l)*(m-l)=k*m)
    (hs : s*m=m-k) :
    1-C=A*B*s*s ∧ A-C+B=2*A*B*s := by
  constructor <;> grind

-- The actual scalar inequality used in the induction. U,V represent
-- sqrt(B),sqrt(C). No auxiliary positivity theorem is assumed.
theorem convolution_step (A B C s U V x y u v : R)
    (hA0 : 0 ≤ A) (hA1 : A ≤ 1) (hB0 : 0 ≤ B) (hB1 : B ≤ 1)
    (_hC0 : 0 ≤ C) (hC1 : C ≤ 1)
    (hU : U*U=B) (hV : V*V=C)
    (h1 : 1-C = A*B*s*s) (h2 : A-C+B = 2*A*B*s) :
    A*x*x*u*u+(U*x*v+V*y*u)*(U*x*v+V*y*u) ≤
      (x*x+y*y)*(u*u+v*v) := by
  let a := (1-A)*x*x+(1-C)*y*y
  let c := (1-B)*x*x+y*y
  let b := -U*V*x*y
  have hsq (z : R) : 0 ≤ z*z := by
    simpa [Semiring.pow_two] using (sq_nonneg (a := z))
  have ha0 : 0 ≤ 1-A := by grind
  have hb0 : 0 ≤ 1-B := by grind
  have hc0 : 0 ≤ 1-C := by grind
  have ha : 0 ≤ a := by
    have hxa := mul_nonneg ha0 (hsq x)
    have hyc := mul_nonneg hc0 (hsq y)
    dsimp [a]
    grind
  have hc : 0 ≤ c := by
    have hxb := mul_nonneg hb0 (hsq x)
    have hy := hsq y
    dsimp [c]
    grind
  have hd0 : a*c-b*b = A*B*(x*x-s*(x*x+y*y))*(x*x-s*(x*x+y*y)) := by
    dsimp [a,b,c]
    rw [← determinant_square A B C s x y h1 h2]
    grind
  have hd : 0 ≤ a*c-b*b := by
    rw [hd0]
    have hab := mul_nonneg hA0 hB0
    have ht := mul_nonneg hab (hsq (x*x-s*(x*x+y*y)))
    grind
  have h := psd2 a b c u v ha hc hd
  have he : a*u*u+2*b*u*v+c*v*v =
      (x*x+y*y)*(u*u+v*v) -
      (A*x*x*u*u+(U*x*v+V*y*u)*(U*x*v+V*y*u)) := by
    dsimp [a,b,c]
    grind
  rw [he] at h
  grind

-- Exact polynomial for the positive branch h(F)-193/1000, after
-- clearing denominators by 131243278125000. y=F-72/5.
def P (x : R) : R := 54150*(250*x*x-981*x-500)*(250*x*x-981*x-500)
    -872423000000*x*x+105918389821875

theorem quartic_decomposition (x y : R) (hy : 5*y=5*x-72) :
    P x = y*y*(3384375000*x*x+70909425000*x+506558788150)
      -61764119280*y+2493693459 := by
  unfold P
  grind

theorem quadratic_positive (y : R) :
    0 < 506558788150*y*y-61764119280*y+2493693459 := by
  have hsq : 0 ≤ (1013117576300*y-61764119280)*(1013117576300*y-61764119280) := by
    simpa [Semiring.pow_two] using (sq_nonneg (a := 1013117576300*y-61764119280))
  have hid : 2026235152600*(506558788150*y*y-61764119280*y+2493693459) =
      (1013117576300*y-61764119280)*(1013117576300*y-61764119280)+1238002916000419125000 := by grind
  grind

theorem quartic_positive (x y : R) (hx : 0 ≤ x) (hy : 5*y=5*x-72) : 0 < P x := by
  rw [quartic_decomposition x y hy]
  have h := quadratic_positive y
  have hxx : 0 ≤ x*x := by simpa [Semiring.pow_two] using (sq_nonneg (a := x))
  have hyy : 0 ≤ y*y := by simpa [Semiring.pow_two] using (sq_nonneg (a := y))
  have hq : 0 ≤ 3384375000*x*x+70909425000*x := by grind
  have h1 := mul_nonneg hyy hq
  grind

theorem inactive_branch (x : R) (hx : 0 ≤ x) (hp : 250*x*x-981*x-500 ≤ 0) :
    x*x < 25 := by
  by_cases h5 : 5 ≤ x
  · have h1 := mul_nonneg (show 0 ≤ x-5 by grind) (show 0 ≤ 250*x+269 by grind)
    grind
  · have hlt : x < 5 := by grind
    have h1 := mul_le_mul_of_nonneg_right (show x ≤ 5 by grind) hx
    have h2 := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<5 by grind)
    grind

-- Positive-part version of the polynomial, covering BOTH cases.
variable [DecidableLE F]

def pp (x : F) : F := if 0 ≤ x then x else 0

theorem positive_part_cert (x : F) (hx : 0 ≤ x) :
    0 < 54150*pp (250*x*x-981*x-500)*pp (250*x*x-981*x-500)
      -872423000000*x*x+105918389821875 := by
  by_cases hp : 0 ≤ 250*x*x-981*x-500
  · simp only [pp, ite_eq_left hp]
    let y := x-72/5
    have hy : 5*y=5*x-72 := by dsimp [y]; grind
    exact quartic_positive x y hx hy
  · simp only [pp, ite_eq_right hp]
    have hp0 : 250*x*x-981*x-500 ≤ 0 := by grind
    have h := inactive_branch x hx hp0
    grind

-- This is the exact normalized Fourier polynomial inequality used in the
-- manuscript: c=1/25915, b=10804/475, a=981/1000.
theorem h_bound (x : F) (hx : 0 ≤ x) :
    (193:F)/1000 <
      1-x*x/150+(3/5475+1/25915)*
        (pp (x*x-981/250*x-2)*pp (x*x-981/250*x-2))/(10804/475)
          +(1/25915)*(1+x*x/2) := by
  have h := positive_part_cert x hx
  have hp : pp (250*x*x-981*x-500) = 250*pp (x*x-981/250*x-2) := by
    have he : 250*x*x-981*x-500 = 250*(x*x-981/250*x-2) := by grind
    by_cases h0 : 0 ≤ x*x-981/250*x-2
    · have h1 := mul_nonneg (show (0:F) ≤ 250 by grind) h0
      have h2 : 0 ≤ 250*x*x-981*x-500 := by grind
      simp only [pp, ite_eq_left h0, ite_eq_left h2]
      exact he
    · have h1 : x*x-981/250*x-2 < 0 := by grind
      have h2 := mul_neg_of_pos_of_neg (show (0:F) < 250 by grind) h1
      have h3 : ¬0 ≤ 250*x*x-981*x-500 := by grind
      simp only [pp, ite_eq_right h0, ite_eq_right h3]
      grind
  rw [hp] at h
  have he : 54150*(250*pp (x*x-981/250*x-2))*(250*pp (x*x-981/250*x-2))
       -872423000000*x*x+105918389821875 =
      131243278125000*((1-x*x/150+(3/5475+1/25915)*
        (pp (x*x-981/250*x-2)*pp (x*x-981/250*x-2))/(10804/475)
          +(1/25915)*(1+x*x/2))-(193:F)/1000) := by grind
  rw [he] at h
  grind

-- The rational trace-cubic bound is safe: 981/1000 > 74/sqrt(76*75).
theorem trace_ratio_cert : (981:Nat)^2*76*75 > 1000^2*74^2 := by decide

-- Constant ratios and the exact binomial counts for the color certificate.
def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => choose n j * (n-j)/(j+1)

theorem B_value : 2*choose 75 18 = 191230475831922200 := by decide

theorem D_value : choose 76 38 = 6892620648693261354600 := by decide

theorem color_cert :
    2909*1000*(191230475831922200*25915+6892620648693261354600) <
      193*6892620648693261354600*25915 := by decide

theorem dimension_cert : 76*75/2=2850 ∧ 2909+1>2850+1 := by decide

#print axioms psd2
#print axioms determinant_square
#print axioms ratio_identities
#print axioms convolution_step
#print axioms quartic_decomposition
#print axioms quadratic_positive
#print axioms quartic_positive
#print axioms inactive_branch
#print axioms positive_part_cert
#print axioms h_bound
#print axioms trace_ratio_cert
#print axioms B_value
#print axioms D_value
#print axioms color_cert
#print axioms dimension_cert
end TriBorsukSharp135
