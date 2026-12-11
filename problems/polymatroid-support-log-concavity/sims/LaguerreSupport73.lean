import Std
set_option warningAsError true

namespace LaguerreSupport73
open Lean.Grind Std

section Algebra
variable {F : Type} [Field F]

def Q (n R x w k : F) : F := (n-k)*x+w*k*(R-k+1)

/-- The extension bound is a concave quadratic in the support size. -/
theorem quadratic_second_difference (n R x w k : F) :
    2*Q n R x w k-Q n R x w (k-1)-Q n R x w (k+1)=2*w := by
  unfold Q
  grind

/-- Exact square decomposition for the local LC margin. -/
theorem quadratic_lc_identity (n R x w k : F) :
    4*(Q n R x w k^2-Q n R x w (k-1)*Q n R x w (k+1)) =
      (Q n R x w (k-1)-Q n R x w (k+1))^2 +
      4*w*(Q n R x w (k-1)+Q n R x w (k+1))+4*w^2 := by
  unfold Q
  grind

/-- Two shift operators compose with the falling-factorial coefficients. -/
theorem two_extensions (R k x y a b c : F) :
    (a+x*(R-k+1)*b)+y*(R-k+1)*(b+x*(R-k+2)*c) =
    a+(x+y)*(R-k+1)*b+x*y*(R-k+1)*(R-k+2)*c := by grind

end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
  [IsLinearOrder F] [OrderedRing F]

/-- Concavity plus nonnegativity implies log-concavity at a triple. -/
theorem concavity_implies_lc (a b c : F) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : 0 ≤ c) (h : a+c ≤ 2*b) : a*c ≤ b^2 := by
  have h1 : 0 ≤ 2*b-a-c := by grind
  have h2 : 0 ≤ 2*b+a+c := by grind
  have hp := OrderedRing.mul_nonneg h1 h2
  have hs : 0 ≤ (a-c)^2 := by
    by_cases h3 : 0 ≤ a-c
    · have h4 := OrderedRing.mul_nonneg h3 h3
      grind
    · have h4 : 0 ≤ c-a := by grind
      have h5 := OrderedRing.mul_nonneg h4 h4
      grind
  have he : 4*(b^2-a*c) = (a-c)^2+(2*b-a-c)*(2*b+a+c) := by grind
  grind

/-- Local normalized extension inequality, with all endpoint coefficients nonnegative. -/
theorem local_extension_lc (n R k w A B C D : F)
    (hk : 1 ≤ k) (hn : k+1 ≤ n) (hr : k+1 ≤ R) (hw : 0 ≤ w)
    (ha : 0 ≤ A) (hb : 0 < B) (hc : 0 < C) (hd : 0 ≤ D)
    (hleft : A*C ≤ B^2) (hright : B*D ≤ C^2) :
    ((n-k)*C+w*k*(R-k+1)*B)^2 ≥
      ((n-k+1)*B+w*(k-1)*(R-k+2)*A)*
      ((n-k-1)*D+w*(k+1)*(R-k)*C) := by
  let u := w*(k-1)*(R-k+2)
  let v := w*k*(R-k+1)
  let z := w*(k+1)*(R-k)
  let pm := (n-k+1)*B+u*A
  let p := (n-k)*C+v*B
  let pp := (n-k-1)*D+z*C
  let qm := (n-k+1)*C+u*B
  let qp := (n-k-1)*C+z*B
  have hu : 0 ≤ u := by
    have h1 : 0 ≤ k-1 := by grind
    have h2 : 0 ≤ R-k+2 := by grind
    exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hw h1) h2
  have hv : 0 ≤ v := by
    have h1 : 0 ≤ k := by grind
    have h2 : 0 ≤ R-k+1 := by grind
    exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hw h1) h2
  have hz : 0 ≤ z := by
    have h1 : 0 ≤ k+1 := by grind
    have h2 : 0 ≤ R-k := by grind
    exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hw h1) h2
  have hn1 : 0 ≤ n-k+1 := by grind
  have hn2 : 0 ≤ n-k := by grind
  have hn3 : 0 ≤ n-k-1 := by grind
  have hB : 0 ≤ B := by grind
  have hC : 0 ≤ C := by grind
  have hpm : 0 ≤ pm := by
    have h1 := OrderedRing.mul_nonneg hn1 hB
    have h2 := OrderedRing.mul_nonneg hu ha
    grind
  have hp : 0 ≤ p := by
    have h1 := OrderedRing.mul_nonneg hn2 hC
    have h2 := OrderedRing.mul_nonneg hv hB
    grind
  have hpp : 0 ≤ pp := by
    have h1 := OrderedRing.mul_nonneg hn3 hd
    have h2 := OrderedRing.mul_nonneg hz hC
    grind
  have hqm : 0 ≤ qm := by
    have h1 := OrderedRing.mul_nonneg hn1 hC
    have h2 := OrderedRing.mul_nonneg hu hB
    grind
  have hqp : 0 ≤ qp := by
    have h1 := OrderedRing.mul_nonneg hn3 hC
    have h2 := OrderedRing.mul_nonneg hz hB
    grind
  have h1 : C*pm ≤ B*qm := by
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hleft hu
    grind
  have h2 : B*pp ≤ C*qp := by
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hright hn3
    grind
  have hc1 : qm+qp ≤ 2*p := by
    have hwb := OrderedRing.mul_nonneg hw hB
    have he : 2*p-qm-qp = 2*w*B := by grind
    grind
  have hq := concavity_implies_lc qm p qp hqm hp hqp hc1
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h1 (OrderedRing.mul_nonneg hB hpp)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 (OrderedRing.mul_nonneg hB hqm)
  have h5 : (B*C)*(pm*pp) ≤ (B*C)*(qm*qp) := by grind
  have h6 := OrderedRing.mul_le_mul_of_nonneg_left hq (OrderedRing.mul_nonneg hB hC)
  have h7 : (B*C)*(pm*pp) ≤ (B*C)*p^2 := by grind
  have hpos : 0 < B*C := by
    have hh := OrderedRing.mul_lt_mul_of_pos_left hb hc
    grind
  have hfinal : pm*pp ≤ p^2 := by
    by_cases hle : pm*pp ≤ p^2
    · exact hle
    · have hlt : p^2 < pm*pp := by grind
      have hm := OrderedRing.mul_lt_mul_of_pos_left hlt hpos
      grind
  exact hfinal

end Ordered

#print axioms quadratic_second_difference
#print axioms quadratic_lc_identity
#print axioms two_extensions
#print axioms concavity_implies_lc
#print axioms local_extension_lc
end LaguerreSupport73
