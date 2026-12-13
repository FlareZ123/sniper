import Std

namespace Dense75

-- All certificates use integer hundredths; actual cost bounds are strict.
theorem ell_budget : (34 : Int) + 2*34 + 4*8 < 2*70 := by decide

theorem b_insert_budget : (34 : Int) + 4*12 = 82 := by decide

theorem s_insert_budget : (34 : Int) + 4*34 = 170 := by decide

theorem offcycle_large (b : Int) (hb : b >= 3) :
    82*(b-2)+32 < 140*(b-2) := by omega

theorem offcycle_defect (u : Nat) :
    (u+1)*u+2 >= 2*(u+1) := by
  cases u with
  | zero => decide
  | succ u =>
    change (u+2)*(u+1)+2 >= 2*(u+2)
    have hm : (u+2)*(u+1) >= 2*(u+1) := Nat.mul_le_mul_right _ (by omega)
    omega

theorem single_cycle_budget (b : Int) (hb : b >= 2) :
    82*(b-1)+16 < 140*(b-1) := by omega

theorem multiple_cycle_defect (a b : Int) :
    (2+2*a+b)*(1+2*a+b)-2*(a+1) = 4*a+3*b+(2*a+b)*(2*a+b) := by grind

theorem multiple_cycle_budget (a b : Int) (_ha : a >= 0) (hb : b >= 0)
    (hne : a+b > 0) : 170*a+82*b < 70*(4*a+3*b) := by omega

theorem degree_defect_identity (d c : Int) :
    (d-2)*(d-3) = ((d-2)*(d-3)-2*(c-1))+2*(c-1) := by omega

theorem lower_bound_mixed (x a f m q C F : Int)
    (hcount : a+f+m+q=x+C) (hc : C>=1) (hf : f<=F) :
    m >= x+1-a-q-F := by omega

theorem degree_two_pair (k L D t : Int) (h1 : L+D+t=k)
    (h2 : L+2*D+3*t=2*(k-1)) : L=t+2 ∧ D=k-2*t-2 := by omega

theorem original_cycle_count (k a L : Int) (h1 : k+2*a<=2*k-2+L) :
    2*(k-a) >= k+2-L := by omega

#print axioms ell_budget
#print axioms b_insert_budget
#print axioms s_insert_budget
#print axioms offcycle_large
#print axioms offcycle_defect
#print axioms single_cycle_budget
#print axioms multiple_cycle_defect
#print axioms multiple_cycle_budget
#print axioms degree_defect_identity
#print axioms lower_bound_mixed
#print axioms degree_two_pair
#print axioms original_cycle_count
end Dense75
