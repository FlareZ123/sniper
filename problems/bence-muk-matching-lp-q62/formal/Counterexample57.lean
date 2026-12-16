import PrefixObjective39
import Witness57
namespace BenceMuk39
set_option maxRecDepth 4096
set_option maxHeartbeats 400000
attribute [local irreducible] edges dpCount goodCount


def w57 : List Nat → Nat := weight p57 172

theorem feasible57 : feasible w57 172 57 := weight_feasible p57 172 57

theorem objective57 : ((edges 172 57).map w57).sum = 29945637245151822139030236741026899493841232418 := by
  have h := objective_identity p57 172 57
  rw [exact57.2.2.2.1,exact57.2.2.2.2,exact57.2.2.1,exact57.1] at h
  change objective p57 172 57 = _
  have hnum : 15532333477105988953136857778184646057111423986 + 18006245903732197649872334836868515289660499360 = 29945637245151822139030236741026899493841232418 + 3282489620104774849325984583735425382419303008 + 310452515581589614652971290290836470511387920 := by decide
  exact Nat.add_right_cancel (Nat.add_right_cancel (h.trans hnum))

theorem exact_target57 : (edges 172 57).length - (edges 170 57).length = 9980206062921334356324588688651929017137408560 := by
  have hN := (count_all 172 57).symm.trans exact57.1
  have hM := (count_all 170 57).symm.trans exact57.2.1
  rw [hN,hM]

theorem counterexample57 : ∃ w : List Nat → Nat,
  feasible w 172 57 ∧
  3*((edges 172 57).length-(edges 170 57).length) < ((edges 172 57).map w).sum := by
  refine ⟨w57,feasible57,?_⟩
  rw [exact_target57,objective57]
  decide +kernel

#print axioms feasible57
#print axioms objective57
#print axioms exact_target57
#print axioms counterexample57
end BenceMuk39
