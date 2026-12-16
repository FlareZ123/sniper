import Std
open Lean.Grind Std
namespace UnitaryTensor10
set_option linter.unusedSectionVars false
set_option maxHeartbeats 200000
section Algebra
variable {R : Type} [CommRing R]
def reQuartic (c0 c2 c4 : R) : R := c0-6*c2+c4
def mulComplex (a b : R × R) : R × R := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
theorem fourth_real (x y : R) :
    (mulComplex (mulComplex (x,y) (x,y)) (mulComplex (x,y) (x,y))).1 =
    reQuartic (x^4) (x^2*y^2) (y^4) := by
  simp [mulComplex,reQuartic]; grind
theorem dirichlet_difference (n B0 m4 B : R)
    (hm : (n+1)*(n+2)*(n+3)*m4=3*n*B0)
    (hb : (n+1)^2*B=B0) :
    (n+1)^2*(n+2)*(n+3)*(6*B-2*m4)=6*(4*n+6)*B0 := by grind
structure M2 (R : Type) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq
def mm (M N : M2 R) : M2 R :=
  ⟨M.a*N.a+M.b*N.c,M.a*N.b+M.b*N.d,M.c*N.a+M.d*N.c,M.c*N.b+M.d*N.d⟩
def sub (M N : M2 R) : M2 R := ⟨M.a-N.a,M.b-N.b,M.c-N.c,M.d-N.d⟩
def bracket (M N : M2 R) : M2 R := sub (mm M N) (mm N M)
def plane (i a b : R) : M2 R := ⟨0,a+i*b,-a+i*b,0⟩
theorem plane_commutator (i a b c d : R) :
    bracket (plane i a b) (plane i c d) = ⟨2*i*(a*d-b*c),0,0,-2*i*(a*d-b*c)⟩ := by
  simp [bracket,sub,mm,plane,M2.mk.injEq]; grind
theorem separated_quartic (a b c t : R) (i : R) (hi : i*i = -1) :
    a*i^4+b*i^3*t+c*i^2*t^2 = a-b*i*t-c*t^2 := by grind
theorem square_imag (a b : R) : (mulComplex (a,b) (a,b)).2=2*a*b := by
  simp [mulComplex]; grind
end Algebra
section Order
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]
theorem abs_trace_identity (a : R) :
    (if 0 ≤ a then a else -a)=2*(if 0 ≤ a then a else 0)-a := by
  by_cases h : 0 ≤ a <;> simp [h] <;> grind
theorem abs_from_upper (a C : R) (hC : 0 ≤ C) (ha : a ≤ C) :
    (if 0 ≤ a then a else -a) ≤ 2*C-a := by
  by_cases h : 0 ≤ a <;> simp [h] <;> grind
theorem one_block_gap (p m4 B : R) (hp : 0 < p) (hm : 5*m4=p) (hb : 9*B=p) :
    0 < 6*B-2*m4 := by grind
theorem dirichlet_gap (n B0 m4 B : R) (hn : 0 < n) (hB0 : 0 < B0)
    (hm : (n+1)*(n+2)*(n+3)*m4=3*n*B0)
    (hb : (n+1)^2*B=B0) : 0 < 6*B-2*m4 := by
  have h := dirichlet_difference n B0 m4 B hm hb
  have h1 : 0 < n+1 := by grind
  have h2 : 0 < n+2 := by grind
  have h3 : 0 < n+3 := by grind
  have hd := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos h1 h1) h2) h3
  have h4 : 0 < (4*n+6) := by grind
  have hp := OrderedRing.mul_pos (OrderedRing.mul_pos (show (0:R)<6 from by grind) h4) hB0
  by_cases ht : 0 < 6*B-2*m4
  · exact ht
  · have hh : 6*B-2*m4 ≤ 0 := by grind
    have hdp : 0 ≤ (n+1)^2*(n+2)*(n+3) := by grind
    have hl := OrderedRing.mul_le_mul_of_nonneg_left hh hdp
    grind
end Order
#print axioms fourth_real
#print axioms dirichlet_difference
#print axioms plane_commutator
#print axioms separated_quartic
#print axioms square_imag
#print axioms abs_trace_identity
#print axioms abs_from_upper
#print axioms one_block_gap
#print axioms dirichlet_gap
end UnitaryTensor10
