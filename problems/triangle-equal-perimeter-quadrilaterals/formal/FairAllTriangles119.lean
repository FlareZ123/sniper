import Std

/-! Ordered-field core of the analytic four-quad construction.
The implicit function theorem and the geometric mesh are in the manuscript. -/
namespace FairAllTriangles119
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]
set_option linter.unusedSectionVars false

def C (L M : F) : F := L*M+L-M^2-1
def J (L M a : F) : F := L*(2-a-L)*(M-a)-(L^2+L*a-2*a)*(L+a-1)

theorem determinant (L M a : F) (ha : 2*a=L^2-M^2+1) :
    2*J L M a = -(L+M-1)*(L+M+1)*C L M := by
  unfold J C
  grind

theorem negative_C (L M : F) (hL : L<1) (hLM : L≤M) (hM : 0≤M) :
    C L M < 0 := by
  have h := OrderedRing.mul_nonneg (a := M) (b := M-L) hM (by grind)
  unfold C
  grind

theorem positive_J (L M a : F) (ha : 2*a=L^2-M^2+1)
    (hL : L<1) (hLM : L≤M) (hM : 0≤M) (hs : 1<L+M) : 0<J L M a := by
  have hc := negative_C L M hL hLM hM
  have hp : 0 < (L+M-1)*(L+M+1)*(-C L M) :=
    OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) (by grind)) (by grind)
  have he := determinant L M a ha
  grind

theorem sum_derivative (L M a X Y : F)
    (h1 : L*(2-a-L)*X+(L^2+L*a-2*a)*Y=a^2)
    (h2 : (L+a-1)*X+(M-a)*Y=0) :
    J L M a * (X+Y) = a^2*((M-a)-(L+a-1)) := by
  unfold J
  grind

theorem unequal_positive (L M a X Y : F) (ha : 2*a=L^2-M^2+1)
    (hL : L<1) (hLM : L<M) (hM : 0≤M) (hs : 1<L+M) (ha0 : 0<a)
    (h1 : L*(2-a-L)*X+(L^2+L*a-2*a)*Y=a^2)
    (h2 : (L+a-1)*X+(M-a)*Y=0) : 0<X+Y := by
  have hJ := positive_J L M a ha hL (by grind) hM hs
  have he := sum_derivative L M a X Y h1 h2
  have hq : (M-a)-(L+a-1)=(M-L)*(L+M+1) := by grind
  have hp : 0<a^2*((M-a)-(L+a-1)) := by
    rw [hq]
    have h1 := OrderedRing.mul_pos ha0 ha0
    have h2 : 0<(M-L)*(L+M+1) := OrderedRing.mul_pos (by grind) (by grind)
    have h3 := OrderedRing.mul_pos h1 h2
    grind
  by_cases hn : X+Y≤0
  · have hneg : 0≤J L M a * (-(X+Y)) := OrderedRing.mul_nonneg (by grind) (by grind)
    grind
  · grind

/-- The nonlinear alternating-perimeter coefficient vanishes at the
first-order isosceles solution. -/
theorem iso_alt_zero (l k w : F) (hk : 4*(1-l)*(2*l+1)*k=1)
    (hw : 4*w= -(2*l-1)^2*k) :
    (5-4*l^2)*k^2+4*k*w-k=0 := by
  have h1 : (4*(1-l)*(2*l+1)*k)*k=k := by rw [hk]; grind
  have h2 : (4*w)*k=(-(2*l-1)^2*k)*k := by rw [hw]
  grind

theorem iso_second_sum (l k w S Z : F)
    (hpos : 1<2*l) (hw : 4*w= -(2*l-1)^2*k)
    (ha : -(S+2*Z)-8*k*w=0) (hp : 2*l*S+2*Z=0) :
    S= -2*(2*l-1)*k^2 := by
  have he : (2*l-1)*(S+2*(2*l-1)*k^2)=0 := by grind
  by_cases h : S+2*(2*l-1)*k^2=0
  · grind
  · have hz : (2*l-1)=0 := by grind
    grind

theorem iso_gap_positive (l k w S Z gap : F)
    (hpos : 1<2*l) (hupper : l<1) (hk : 0<k)
    (hw : 4*w= -(2*l-1)^2*k)
    (ha : -(S+2*Z)-8*k*w=0) (hp : 2*l*S+2*Z=0)
    (hg : 2*gap=S+2*k^2) : 0<gap := by
  have he := iso_second_sum l k w S Z hpos hw ha hp
  have hg2 : gap=2*(1-l)*k^2 := by grind
  have hq := OrderedRing.mul_pos hk hk
  have hf : 0<2*(1-l) := by grind
  have hm := OrderedRing.mul_pos hf hq
  grind

#print axioms determinant
#print axioms negative_C
#print axioms positive_J
#print axioms sum_derivative
#print axioms unequal_positive
#print axioms iso_alt_zero
#print axioms iso_second_sum
#print axioms iso_gap_positive
end FairAllTriangles119
