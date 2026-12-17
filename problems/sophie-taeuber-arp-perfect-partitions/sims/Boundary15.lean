import Std

set_option warningAsError true

namespace Boundary15

-- All arithmetic here is exact integer arithmetic; geometry is in the manuscript.
theorem trapezoid_factor (a b : Int) :
    (b-a)*(b+a)=b*b-a*a := by
  rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm a b]
  omega

theorem recover_factor (a b u v : Int)
    (hu : u=b-a) (hv : v=b+a) : 2*b=u+v ∧ 2*a=v-u := by omega

theorem trapezoid_factor_injective (a b a' b' : Int)
    (h1 : b-a=b'-a') (h2 : b+a=b'+a') : a=a' ∧ b=b' := by omega

theorem factor_bound (a b n : Int) (ha : 0 ≤ a) (hab : a<b) (hb : b≤n) :
    0 < b-a ∧ b-a ≤ b+a ∧ b+a ≤ 2*n-1 := by omega

theorem prime_factor_base (a b n : Int) (hb : b≤n) (hu : b-a=1) :
    b+a ≤ 2*n-1 := by omega

theorem full_cell_inner (p q s : Int) (w : p+3≤q)
    (lo : p≤s) (hi : s+2≤q) : max (2*s) (2*p+2) < min (2*s+4) (2*q-2) := by omega

theorem low_cut_neighbors (p q s : Int) (w : p+3≤q) (h : s=p-1) :
    p≤s+1 ∧ s+3≤q := by omega

theorem high_cut_neighbors (p q s : Int) (w : p+3≤q) (h : s=q-1) :
    p≤s-1 ∧ s+1≤q := by omega

theorem no_double_cut (p q s : Int) (w : p+3≤q) :
    ¬ (s=p ∧ s+2=q) := by omega

theorem minority_count (f c m l d : Nat) (hf : f≤4) (hc : c≤4)
    (hm : 2*m≤2*f+c) (hd : d≤l+c) : m≤6 ∧ d≤l+4 := by omega

theorem opposite_corner_cases (p q X Y : Int) (w : p+3≤q) :
    ¬ (p=X ∧ q=X) ∧ ¬ (p=Y ∧ q=Y) := by omega

theorem corner_budget (corners exceptional : Nat) (h : corners≤6)
    (h' : exceptional≤2*corners) : exceptional≤12 := by omega

theorem defect_one_count (A r n L : Nat) (mass : r*(A+1)=6*n*n+L) :
    L = r*(A+1)-6*n*n := by omega

#print axioms trapezoid_factor
#print axioms recover_factor
#print axioms trapezoid_factor_injective
#print axioms factor_bound
#print axioms prime_factor_base
#print axioms full_cell_inner
#print axioms low_cut_neighbors
#print axioms high_cut_neighbors
#print axioms no_double_cut
#print axioms minority_count
#print axioms opposite_corner_cases
#print axioms corner_budget
#print axioms defect_one_count
end Boundary15
