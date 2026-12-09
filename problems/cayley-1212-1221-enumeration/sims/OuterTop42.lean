import Std
namespace OuterTop42

theorem top_degree_saturation (h C e n q M : Int)
    (hh : 3 ≤ h) (hc : C ≤ q) (he : C-e ≤ n)
    (hm : M ≤ (h-1)*C-e) (ht : M = (h-2)*q+n) :
    C=q ∧ e=q-n ∧ M=(h-1)*C-e := by
  have heq : (h-1)*C = (h-2)*C+C := by
    simp only [Int.sub_mul, Int.one_mul]; omega
  have hc' : C=q := by
    by_cases hn : C=q
    · exact hn
    · exfalso
      have hl := Int.mul_lt_mul_of_pos_left (show C<q by omega) (show 0<h-2 by omega)
      omega
  subst C
  omega

theorem top_primitive_saturation (h C e n q M : Int)
    (hh : 2 ≤ h) (hc : C ≤ q) (he : C-e ≤ n)
    (hm : M ≤ (h-1)*C-e) (ht : 2*M+e = (2*h-3)*q+n) :
    C=q ∧ e=q-n ∧ M=(h-1)*C-e := by
  have heq : (2*h-3)*C = 2*((h-1)*C)-C := by
    simp only [Int.sub_mul, Int.one_mul, Int.mul_sub, Int.mul_assoc]; omega
  have hc' : C=q := by
    by_cases hn : C=q
    · exact hn
    · exfalso
      have hl := Int.mul_lt_mul_of_pos_left (show C<q by omega) (show 0<2*h-3 by omega)
      omega
  subst C
  omega

theorem primitive_top_same_marker (h C e n q M : Int)
    (hh : 2 ≤ h) (hc : C ≤ q) (he : C-e ≤ n)
    (hm : M ≤ (h-1)*C-e) (ht : 2*M+e = (2*h-3)*q+n) :
    M=(h-2)*q+n := by
  obtain ⟨hc',heq,hm'⟩ := top_primitive_saturation h C e n q M hh hc he hm ht
  rw [hc'] at hm'
  have heq' : (h-1)*q = (h-2)*q+q := by
    simp only [Int.sub_mul, Int.one_mul]; omega
  omega

theorem generic_gap_sum (q t : Int) :
    1+(q*(t+1)+1)+q+(q*(t+1)+1)+q+(q*(t+1)+1)+1 = (3*t+5)*q+5 := by
  simp only [Int.mul_add, Int.add_mul, Int.mul_one, Int.mul_assoc]
  rw [Int.mul_comm t q]
  omega

theorem exceptional_gap_sum (q u : Int) :
    1+(q+1)+q+q+(q+u+1)+(q-u+1)+1=5*q+5 := by omega

#print axioms top_degree_saturation
#print axioms top_primitive_saturation
#print axioms primitive_top_same_marker
#print axioms generic_gap_sum
#print axioms exceptional_gap_sum
end OuterTop42
