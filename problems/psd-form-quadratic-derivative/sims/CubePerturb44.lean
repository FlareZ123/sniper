import Std
namespace CubePerturb44

theorem negativeRowBound : (2:Rat) < (3/2)*(3/2) ∧ (8:Rat) < 3*3 ∧ 3*(3/2:Rat)+3 < 8 := by decide +kernel

theorem perturbReserve : (16:Rat)*(1+100/101)-27-19/4-8/101 = 5/404 ∧ (0:Rat)<5/404 := by decide +kernel
#print axioms negativeRowBound
#print axioms perturbReserve
end CubePerturb44
