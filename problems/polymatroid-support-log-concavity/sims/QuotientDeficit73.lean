import Std
set_option warningAsError true

namespace QuotientDeficit73
open Lean.Grind Std

section Algebra
variable {F : Type} [Field F]

/-- Schur-complement decomposition for the two quotient rank types.
The last three variables stand for sums of squares of group and class sums. -/
theorem schur_decomposition (a b c N L Qs Ns Ls : F) :
    (a*N+b*L)^2 - a*(a*N^2+2*b*N*L+c*L^2-(a-b)*Qs-b*Ns-c*Ls) =
      (b^2-a*c)*L^2+a*(a-b)*Qs+a*b*Ns+a*c*Ls := by
  grind

/-- Nonloop quotient-group budget, with p parallel classes of the original matroid. -/
theorem nonloop_budget_identity (a b p : F) :
    a*(p*(a-b)+b)-a^2 = a*(p-1)*(a-b) := by grind

/-- Loop quotient-group budget after clearing the denominator a*p. -/
theorem loop_budget_identity (a b c p : F) :
    p*b^2-a*c*(p-1)-b^2 = (p-1)*(b^2-a*c) := by grind

/-- Second difference of j times the size-average deficit. -/
theorem deficit_second_difference (k u v w : F) :
    2*k*v-(k-1)*u-(k+1)*w = (k-1)*(2*v-u-w)+2*(v-w) := by grind

end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
  [IsLinearOrder F] [OrderedRing F]

theorem nonloop_budget (a b p : F) (ha : 0 ≤ a) (hab : b ≤ a) (hp : 1 ≤ p) :
    a^2 ≤ a*(p*(a-b)+b) := by
  have h1 : 0 ≤ p-1 := by grind
  have h2 : 0 ≤ a-b := by grind
  have h3 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ha h1) h2
  have he := nonloop_budget_identity a b p
  grind

theorem loop_budget (a b c p : F) (hp : 1 ≤ p) (h : a*c ≤ b^2) :
    b^2 ≤ p*b^2-a*c*(p-1) := by
  have h1 : 0 ≤ p-1 := by grind
  have h2 : 0 ≤ b^2-a*c := by grind
  have h3 := OrderedRing.mul_nonneg h1 h2
  have he := loop_budget_identity a b c p
  grind

theorem averaged_deficit_concavity (k u v w : F) (hk : 1 ≤ k)
    (hmon : w ≤ v) (hconc : u+w ≤ 2*v) :
    (k-1)*u+(k+1)*w ≤ 2*k*v := by
  have h1 : 0 ≤ k-1 := by grind
  have h2 : 0 ≤ 2*v-u-w := by grind
  have h3 := OrderedRing.mul_nonneg h1 h2
  have he := deficit_second_difference k u v w
  grind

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

/-- The mixed support extension preserves the three-term inequality whenever
j times the mean residual capacity is concave at the center. -/
theorem local_capacity_extension_lc (n k u v w A B C D : F)
    (hn : k+1 ≤ n)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) (hconc : u+w ≤ 2*v)
    (ha : 0 ≤ A) (hb : 0 < B) (hc : 0 < C) (hd : 0 ≤ D)
    (hleft : A*C ≤ B^2) (hright : B*D ≤ C^2) :
    ((n-k)*C+v*B)^2 ≥
      ((n-k+1)*B+u*A)*((n-k-1)*D+w*C) := by
  let pm := (n-k+1)*B+u*A
  let p := (n-k)*C+v*B
  let pp := (n-k-1)*D+w*C
  let qm := (n-k+1)*C+u*B
  let qp := (n-k-1)*C+w*B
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
    have h2 := OrderedRing.mul_nonneg hw hC
    grind
  have hqm : 0 ≤ qm := by
    have h1 := OrderedRing.mul_nonneg hn1 hC
    have h2 := OrderedRing.mul_nonneg hu hB
    grind
  have hqp : 0 ≤ qp := by
    have h1 := OrderedRing.mul_nonneg hn3 hC
    have h2 := OrderedRing.mul_nonneg hw hB
    grind
  have h1 : C*pm ≤ B*qm := by
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hleft hu
    grind
  have h2 : B*pp ≤ C*qp := by
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hright hn3
    grind
  have hc1 : qm+qp ≤ 2*p := by
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right hconc hB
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

#print axioms schur_decomposition
#print axioms nonloop_budget_identity
#print axioms loop_budget_identity
#print axioms deficit_second_difference
#print axioms nonloop_budget
#print axioms loop_budget
#print axioms averaged_deficit_concavity
#print axioms concavity_implies_lc
#print axioms local_capacity_extension_lc
end QuotientDeficit73
