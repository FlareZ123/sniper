import Std

namespace CoverEntropyShift23

-- All cutoff inequalities are cleared of rational denominators.
theorem graph_cutoff (a b j : Int) (hb : 0 ≤ b) (ha : 3*b+2 ≤ a)
    (hj : 0 ≤ j) (hcap : 2*j ≤ a+1) :
    j*(a-3*b-2) ≤ (a-j-b)*(a-b) := by
  have hnon : 0 ≤ a-2*b-1 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hcap hnon
  have hs : 0 ≤ (b+1)*(b+1) := Int.mul_nonneg (by omega) (by omega)
  have he1 : (a-b)*(a-b) = (a+1)*(a-2*b-1)+(b+1)*(b+1) := by grind
  have he2 : (a-j-b)*(a-b)-j*(a-3*b-2) = (a-b)*(a-b)-2*j*(a-2*b-1) := by grind
  omega

theorem bipartite_cutoff (a b j : Int) (hb : 0 ≤ b) (ha : 2*b+2 ≤ a)
    (_hj : 0 ≤ j) (hcap : 5*j ≤ 2*a+4) :
    j*(3*a-8*b-10) ≤ 2*(a-j-b)*(a-b) := by
  have hnon : 0 ≤ a-2*b-2 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hcap hnon
  have hs : 0 ≤ (b+2)*(b+2) := Int.mul_nonneg (by omega) (by omega)
  have he1 : 2*(a-b)*(a-b) = (2*a+4)*(a-2*b-2)+2*((b+2)*(b+2)) := by grind
  have he2 : 2*(a-j-b)*(a-b)-j*(3*a-8*b-10) = 2*(a-b)*(a-b)-5*j*(a-2*b-2) := by grind
  omega

theorem graph_strict (a b H j : Int) (hb : 0 ≤ b) (hH : 0 ≤ H)
    (hj : 0 < j) (hcap : 2*j ≤ a+1)
    (h : H*H+4*H+12*b+20 < 4*a) :
    j*(H*H+4*H+12) < 4*((a-j-b)*(a-b)) := by
  have hs : 0 ≤ H*H := Int.mul_nonneg hH hH
  have ha : 3*b+2 ≤ a := by omega
  have h1 := graph_cutoff a b j hb ha (by omega) hcap
  have h2 : H*H+4*H+12 < 4*(a-3*b-2) := by omega
  have hm := Int.mul_lt_mul_of_pos_left h2 hj
  have he : j*(4*(a-3*b-2)) = 4*(j*(a-3*b-2)) := by grind
  omega

theorem bipartite_strict (a b H j : Int) (hb : 0 ≤ b) (hH : 0 ≤ H)
    (hj : 0 < j) (hcap : 5*j ≤ 2*a+4)
    (h : H*H+4*H+16*b+32 < 6*a) :
    j*(H*H+4*H+12) < 4*((a-j-b)*(a-b)) := by
  have hs : 0 ≤ H*H := Int.mul_nonneg hH hH
  have ha : 2*b+2 ≤ a := by omega
  have h1 := bipartite_cutoff a b j hb ha (by omega) hcap
  have h2 : H*H+4*H+12 < 2*(3*a-8*b-10) := by omega
  have hm := Int.mul_lt_mul_of_pos_left h2 hj
  have he : j*(2*(3*a-8*b-10)) = 2*(j*(3*a-8*b-10)) := by grind
  have he3 : 2*(a-j-b)*(a-b) = 2*((a-j-b)*(a-b)) := by grind
  omega

#print axioms graph_cutoff
#print axioms bipartite_cutoff
#print axioms graph_strict
#print axioms bipartite_strict

end CoverEntropyShift23
