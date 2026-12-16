import Std
set_option warningAsError true

namespace SharedCapacitySupport73
open Lean.Grind Std

section Algebra
variable {F : Type} [Field F]

/-- Aggregate Hessian identity after the two Pascal increments.
E sums heavy coordinates, J sums all unit coordinates, N sums
nonloops in the dual quotient. HS, V, W, G are the corresponding
heavy, unit, nonloop and parallel-class squared sums. -/
theorem shared_defect_identity (a p r E J N HS V W G : F) :
    (a*J+p*(E+N))^2-a*(a*(J^2-V)+2*p*J*(E+N)+
      r*(E+N)^2-r*HS-p*W-(p+r)*G) =
    (p^2-a*r)*(E+N)^2+a^2*V+a*r*HS+a*p*W+a*(p+r)*G := by grind

/-- The determinant of the compressed two-group Schur budget,
after multiplying the two diagonal entries by h and l. -/
theorem group_determinant (h l p b K : F) :
    (l*p^2+(h+l)*(h-1)*K)*(h*b^2+(h+l)*(l-1)*K)-
      h*l*((h+l)*K-p*b)^2 =
    K*(h+l)*(h*(h-1)*(b^2-K)+2*h*l*(p*b-K)+
      l*(l-1)*(p^2-K)) := by grind

/-- Clearing h and l from the compression inequality. -/
theorem budget_expansion (h l p b K E N : F) :
    (h+l)*(h*l*K*(E+N)^2+l*(p^2-K)*E^2+h*(b^2-K)*N^2)-
      h*l*(p*E+b*N)^2 =
    l*(l*p^2+(h+l)*(h-1)*K)*E^2+
      2*h*l*((h+l)*K-p*b)*E*N+
      h*(h*b^2+(h+l)*(l-1)*K)*N^2 := by grind

/-- At a zero top coefficient and one-unit deletion deficit,
conditioning the sum on its nonloop group to zero leaves only
nonpositive squares. -/
theorem rank_one_boundary (a p A V G outside : F) (h : A=0) :
    (a+p)*A^2-a*V-p*G+2*A*outside = -a*V-p*G := by grind

end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
  [IsLinearOrder F] [OrderedRing F]

/-- Nonnegative square in a general ordered field. -/
theorem sq_nonneg (x : F) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · have hm := OrderedRing.mul_nonneg hx hx
    grind
  · have hn : 0 ≤ -x := by grind
    have hm := OrderedRing.mul_nonneg hn hn
    grind

/-- Two-by-two PSD criterion, verified without importing spectral theory. -/
theorem psd2 (A B C x y : F) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hdet : C^2 ≤ A*B) : 0 ≤ A*x^2+2*C*x*y+B*y^2 := by
  by_cases ha : A=0
  · have hC := sq_nonneg C
    have hc : C=0 := by grind
    subst A
    subst C
    have hb := OrderedRing.mul_nonneg hB (sq_nonneg y)
    have he : (0:F)*x^2+2*0*x*y+B*y^2=B*y^2 := by grind
    rw [he]
    exact hb
  · have hp : 0 < A := by grind
    have h1 := sq_nonneg (A*x+C*y)
    have h2 : 0 ≤ A*B-C^2 := by grind
    have h3 := OrderedRing.mul_nonneg h2 (sq_nonneg y)
    have he : A*(A*x^2+2*C*x*y+B*y^2) =
        (A*x+C*y)^2+(A*B-C^2)*y^2 := by grind
    have hn : 0 ≤ A*(A*x^2+2*C*x*y+B*y^2) := by grind
    by_cases h : 0 ≤ A*x^2+2*C*x*y+B*y^2
    · exact h
    · have hlt : A*x^2+2*C*x*y+B*y^2 < 0 := by grind
      have hm := OrderedRing.mul_lt_mul_of_pos_left hlt hp
      grind

/-- The scaled determinant is nonnegative under precisely the
budget inequalities supplied by binomial log concavity. -/
theorem group_determinant_nonneg (h l p b K : F)
    (hh : 1 ≤ h) (hl : 1 ≤ l) (hp : 0 ≤ p) (hbp : p ≤ b)
    (hK : 0 ≤ K) (hKp : K ≤ p^2) :
    h*l*((h+l)*K-p*b)^2 ≤
      (l*p^2+(h+l)*(h-1)*K)*(h*b^2+(h+l)*(l-1)*K) := by
  have hh0 : 0 ≤ h := by grind
  have hl0 : 0 ≤ l := by grind
  have hb : 0 ≤ b := by grind
  have hhl : 0 ≤ h+l := by grind
  have hhm : 0 ≤ h-1 := by grind
  have hlm : 0 ≤ l-1 := by grind
  have hpb := OrderedRing.mul_le_mul_of_nonneg_left hbp hp
  have hbb := OrderedRing.mul_le_mul_of_nonneg_right hbp hb
  have hk1 : 0 ≤ b^2-K := by grind
  have hk2 : 0 ≤ p*b-K := by grind
  have hk3 : 0 ≤ p^2-K := by grind
  have h1 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hh0 hhm) hk1
  have h2 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hh0 hl0) hk2
  have h3 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hl0 hlm) hk3
  have h4 : 0 ≤ h*(h-1)*(b^2-K)+2*h*l*(p*b-K)+
      l*(l-1)*(p^2-K) := by grind
  have h5 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hK hhl) h4
  have he := group_determinant h l p b K
  grind

/-- Compressed heavy/nonloop groups obey the exact Schur budget,
with all denominators cleared. -/
theorem group_schur_budget (h l p b K E N : F)
    (hh : 1 ≤ h) (hl : 1 ≤ l) (hp : 0 ≤ p) (hbp : p ≤ b)
    (hK : 0 ≤ K) (hKp : K ≤ p^2) :
    h*l*(p*E+b*N)^2 ≤
    (h+l)*(h*l*K*(E+N)^2+l*(p^2-K)*E^2+h*(b^2-K)*N^2) := by
  let A := l*p^2+(h+l)*(h-1)*K
  let B := h*b^2+(h+l)*(l-1)*K
  let C := (h+l)*K-p*b
  have hh0 : 0 ≤ h := by grind
  have hl0 : 0 ≤ l := by grind
  have hhl : 0 ≤ h+l := by grind
  have hhm : 0 ≤ h-1 := by grind
  have hlm : 0 ≤ l-1 := by grind
  have ha1 := OrderedRing.mul_nonneg hl0 (sq_nonneg p)
  have ha2 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hhl hhm) hK
  have hb1 := OrderedRing.mul_nonneg hh0 (sq_nonneg b)
  have hb2 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hhl hlm) hK
  have ha : 0 ≤ A := by grind
  have hb : 0 ≤ B := by grind
  have hdet := group_determinant_nonneg h l p b K hh hl hp hbp hK hKp
  have hAB : h*l*C^2 ≤ A*B := by grind
  have hhl0 := OrderedRing.mul_nonneg hh0 hl0
  have hd := OrderedRing.mul_le_mul_of_nonneg_left hAB hhl0
  have hhA := OrderedRing.mul_nonneg hl0 ha
  have hhB := OrderedRing.mul_nonneg hh0 hb
  have hdet2 : (h*l*C)^2 ≤ (l*A)*(h*B) := by grind
  have hpsd := psd2 (l*A) (h*B) (h*l*C) E N hhA hhB hdet2
  have he := budget_expansion h l p b K E N
  grind

end Ordered

#print axioms shared_defect_identity
#print axioms group_determinant
#print axioms budget_expansion
#print axioms rank_one_boundary
#print axioms sq_nonneg
#print axioms psd2
#print axioms group_determinant_nonneg
#print axioms group_schur_budget
end SharedCapacitySupport73
