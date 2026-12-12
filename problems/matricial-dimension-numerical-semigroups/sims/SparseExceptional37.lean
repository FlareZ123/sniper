import Std
namespace SparseExceptional37
open Lean.Grind
variable {K : Type} [CommRing K] [IsCharP K 7]

theorem reduce39 (x : K) (hQ : x^7+x^6+5=0) :
  x^39*(1+x)=5+6*x+3*x^2+6*x^3+6*x^4+6*x^5+5*x^6 := by
  grind

theorem inverse_reduced (x w : K) (hQ : x^7+x^6+5=0)
    (hr : w=5+6*x+3*x^2+6*x^3+6*x^4+6*x^5+5*x^6) :
    x=w+2*w^4+2*w^5+w^6 := by
  grind

theorem exceptional7 (x w : K) (hQ : x^7+x^6+5=0)
    (hw : x^39*(1+x)=w) : x=w+2*w^4+2*w^5+w^6 := by
  apply inverse_reduced x w hQ
  exact hw.symm.trans (reduce39 x hQ)

theorem exceptional7_unit (x w winv : K)
    (hT : x^8+x^7+5*x=0)
    (hH : x^39*(1+x)=w) (hunit : w*winv=1) :
    x=w+2*w^4+2*w^5+w^6 := by
  have hxu : x * (x^38*(1+x)*winv)=1 := by grind
  have hQ : x^7+x^6+5=0 := by grind
  exact exceptional7 x w hQ hH

-- The actual determinant rank locus in characteristic seven is v=u.
-- Both 1287 and 1280 are congruent to 6, not 0, modulo 7.
theorem rank_locus7 (u v : K) (h : 1287*u-1280*v=0) : v=u := by
  grind

theorem genuine_rank7 (u v : K) (h : v-u ≠ 0) : 1287*u-1280*v ≠ 0 := by
  intro hzero
  have he := rank_locus7 u v hzero
  grind

#print axioms exceptional7_unit
#print axioms rank_locus7
#print axioms genuine_rank7
#print axioms reduce39
#print axioms inverse_reduced
#print axioms exceptional7
end SparseExceptional37
