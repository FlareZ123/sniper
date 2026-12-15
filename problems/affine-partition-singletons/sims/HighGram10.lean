import Std

def det3 (a b c : Int) : Int := 1728 - 12*(a*a+b*b+c*c) - 2*a*b*c
def schurCross (a b c d e f : Int) : Int :=
  12*(b*d+c*e)+a*(b*e+c*d)+f*(144-a*a)

theorem pair_minor_nonzero : ∀ a : Fin 5, (144 - (a.val : Int)^2) % 17 ≠ 0 := by decide +kernel
theorem four_rank_two_impossible : ∀ a b c d e f : Fin 5,
  det3 a.val b.val c.val % 17 = 0 →
  det3 a.val d.val e.val % 17 = 0 →
  schurCross a.val b.val c.val d.val e.val f.val % 17 ≠ 0 := by decide +kernel
theorem all_high_collision_gap : 17 * (3 * (14*13/2) + 13*12/2) > 4 * (55*54/2) := by decide +kernel
theorem five_six_small_component : 16*2 > 4*(6*5/2 - 9) := by decide +kernel
theorem high_sixteen_final_budget : 32 + 22 < 57 ∧ 7*4 + 2*10 < 57 ∧ 8*4+10+1 < 57 ∧ 9*4+3 < 57 := by decide +kernel

#print axioms pair_minor_nonzero
#print axioms four_rank_two_impossible
#print axioms all_high_collision_gap
#print axioms five_six_small_component
#print axioms high_sixteen_final_budget
