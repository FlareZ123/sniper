import Std
open Lean.Grind
namespace Proposition23Agent71
set_option linter.unusedSectionVars false

section Ring
variable {R : Type} [CommRing R]

-- A traceless generator C = [[d,e],[f,-d]] squares to (d^2+ef) I.
theorem traceless_square (d e f : R) :
  d*d+e*f=d^2+e*f ∧ d*e+e*(-d)=0 ∧
  f*d+(-d)*f=0 ∧ f*e+(-d)*(-d)=d^2+e*f := by grind

-- J swaps the rows of the normalized one-season matrix.
-- cs^2 - k2*sn^2 = 1 is the hyperbolic identity supplied by analysis.
theorem swapped_trace_det (d e f cs sn : R)
  (h : cs^2-(d^2+e*f)*sn^2=1) :
  f*sn+e*sn=(e+f)*sn ∧
  (f*sn)*(e*sn)-(cs-d*sn)*(cs+d*sn)= -1 := by grind

theorem threshold_difference (mu h delta r : R) :
  (mu-h)^2-(delta^2-2*delta*r*mu+mu^2) =
  2*mu*(delta*r-h)-(delta^2-h^2) := by grind

theorem fixed_m_discriminant (mu delta m ep : R)
  (hm : 2*mu=(1+ep)*m) :
  delta^2-delta*(1-ep)*m+mu^2=(mu+delta)^2-2*delta*m := by grind

theorem discriminant_numerator (a b m ep : R) :
  (a-b-(1-ep)*m)^2+4*ep*m^2 =
  (a-b)^2-2*(a-b)*(1-ep)*m+((1+ep)*m)^2 := by grind

theorem onset_numerator (a b m ep : R) :
  ((1+ep)*m-(a+b))^2-
    ((a-b-(1-ep)*m)^2+4*ep*m^2) =
  4*(a*b-m*(b+ep*a)) := by grind

theorem derivative_square_difference (q c s : R) (h : c^2=1+s^2) :
  (1+q*(c-1))^2-(1+q^2*s^2)=2*q*(1-q)*(c-1) := by grind

theorem derivative_square_upper (q c s : R) (h : c^2=1+s^2) :
  (1+q^2*(c-1))^2-(1+q^2*s^2)=q^2*(q^2-1)*(c-1)^2 := by grind

theorem derivative_high_difference (q A C : R) :
  A+q*(2*q-1)*(C-A)-(1+q^2*(C-1)) =
  (q-1)*(q*(C-1)-(2*q+1)*(A-1)) := by grind
end Ring

section Order
open Std
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- If the spectral parameter mu does not exceed the hyperbolic parameter,
-- the exponential-growth correction cannot be negative.  This lemma
-- formalizes the squared comparison used in the epsilon derivative.
theorem low_q_comparison (q A C S B : R)
  (hq0 : 0<q) (hq1 : q<1) (ha : 1≤A) (hc : 1<C)
  (hcs : C^2=1+S^2) (hb : B^2=1+q^2*S^2) (hbp : 0≤B) :
  B < A+q*(C-A) := by
  have h1 := OrderedRing.mul_pos hq0 (show 0<1-q by grind)
  have h2 := OrderedRing.mul_pos h1 (show 0<C-1 by grind)
  have h3 := OrderedRing.mul_pos (show (0:R)<2 by grind) h2
  have h4 := OrderedRing.mul_nonneg (show 0≤1-q by grind) (show 0≤A-1 by grind)
  have h5 := OrderedRing.mul_nonneg (show 0≤q by grind) (show 0≤C-1 by grind)
  have hs : B^2<(1+q*(C-1))^2 := by
    have he := derivative_square_difference q C S hcs
    grind
  have hpos : 0≤1+q*(C-1) := by grind
  have hc' : B < 1+q*(C-1) := by
    by_cases hh : B < 1+q*(C-1)
    · exact hh
    · have hm := OrderedRing.mul_nonneg
        (show 0≤B-(1+q*(C-1)) by grind)
        (show 0≤B+(1+q*(C-1)) by grind)
      grind
  grind

-- The high-q case needs only C-1 >= 3(A-1), the termwise cosh/sinh bound.
theorem high_q_comparison (q A C S B : R)
  (hq : 1<q) (ha : 1<A) (hc : 1<C) (hca : 3*(A-1)≤C-1)
  (hcs : C^2=1+S^2) (hb : B^2=1+q^2*S^2) (hbp : 0≤B) :
  B < A+q*(2*q-1)*(C-A) := by
  have h1 := OrderedRing.mul_pos (show 0<q-1 by grind) (show 0<A-1 by grind)
  have h2 := OrderedRing.mul_nonneg (show 0≤q by grind)
      (show 0≤C-1-3*(A-1) by grind)
  have h3 : 0<q*(C-1)-(2*q+1)*(A-1) := by grind
  have h4 := OrderedRing.mul_pos (show 0<q-1 by grind) h3
  have h5 := derivative_high_difference q A C
  have h6 : 1+q^2*(C-1) < A+q*(2*q-1)*(C-A) := by grind
  have hq2 := OrderedRing.mul_pos (show 0<q by grind) (show 0<q by grind)
  have hq3 := OrderedRing.mul_pos (show 0<q-1 by grind) (show 0<q+1 by grind)
  have hc2 := OrderedRing.mul_pos (show 0<C-1 by grind) (show 0<C-1 by grind)
  have hprod := OrderedRing.mul_pos (OrderedRing.mul_pos hq2 (show 0<q^2-1 by grind)) hc2
  have he := derivative_square_upper q C S hcs
  have hs : B^2<(1+q^2*(C-1))^2 := by grind
  have hnon := OrderedRing.mul_nonneg (show 0≤q^2 by grind) (show 0≤C-1 by grind)
  have hpos : 0≤1+q^2*(C-1) := by grind
  have hc' : B < 1+q^2*(C-1) := by
    by_cases hh : B < 1+q^2*(C-1)
    · exact hh
    · have hm := OrderedRing.mul_nonneg
        (show 0≤B-(1+q^2*(C-1)) by grind)
        (show 0≤B+(1+q^2*(C-1)) by grind)
      grind
  grind

-- Decreasing migration-rate branch: q>1 and kappa_mu <= 1.
theorem decreasing_q_comparison (q A C S B : R)
  (hq : 1<q) (ha : 1≤A) (hc : 1<C)
  (hcs : C^2=1+S^2) (hb : B^2=1+q^2*S^2) (hbp : 0≤B) :
  q*C-(q-1)*A < B := by
  have h1 := OrderedRing.mul_pos (show 0<q by grind) (show 0<q-1 by grind)
  have h2 := OrderedRing.mul_pos h1 (show 0<C-1 by grind)
  have h3 := OrderedRing.mul_pos (show (0:R)<2 by grind) h2
  have he := derivative_square_difference q C S hcs
  have hs : (1+q*(C-1))^2<B^2 := by grind
  have h4 := OrderedRing.mul_nonneg (show 0≤q-1 by grind) (show 0≤A-1 by grind)
  have h5 := OrderedRing.mul_nonneg (show 0≤q by grind) (show 0≤C-1 by grind)
  have hp : 0≤1+q*(C-1) := by grind
  have hlt : 1+q*(C-1)<B := by
    by_cases hh : 1+q*(C-1) < B
    · exact hh
    · have hm := OrderedRing.mul_nonneg
        (show 0≤(1+q*(C-1))-B by grind)
        (show 0≤(1+q*(C-1))+B by grind)
      grind
  grind

-- A positive determinant sign implies the exact threshold m(b+eps a)<ab.
-- The source parameters imply a*b<0, so no sign change when b+eps*a>=0.
theorem no_decay_if_reverse_large (a b m ep : R)
  (ha : 0<a) (hb : b<0) (hm : 0<m) (he : 0≤b+ep*a) :
  a*b-m*(b+ep*a)<0 := by
  have hp := OrderedRing.mul_pos ha (show 0< -b by grind)
  have hq := OrderedRing.mul_nonneg (show 0≤m by grind) he
  grind
end Order

-- Literal Fig.6 a=2,b=-1, epsilon values; exact m*=2/(1-2 eps).
theorem fig6_onset_data :
  (2:Rat)/(1-2*0)=2 ∧
  (2:Rat)/(1-2*(1/5))=10/3 ∧
  (2:Rat)/(1-2*(3/10))=5 ∧
  (2:Rat)/(1-2*(7/20))=20/3 ∧
  (2:Rat)/(1-2*(2/5))=10 := by grind

#print axioms traceless_square
#print axioms swapped_trace_det
#print axioms threshold_difference
#print axioms fixed_m_discriminant
#print axioms discriminant_numerator
#print axioms onset_numerator
#print axioms derivative_square_difference
#print axioms derivative_square_upper
#print axioms derivative_high_difference
#print axioms low_q_comparison
#print axioms high_q_comparison
#print axioms decreasing_q_comparison
#print axioms no_decay_if_reverse_large
#print axioms fig6_onset_data
end Proposition23Agent71
