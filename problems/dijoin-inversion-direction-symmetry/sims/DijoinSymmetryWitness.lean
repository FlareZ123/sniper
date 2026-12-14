import Std

namespace DijoinSymmetryWitness

-- The first five vertices in an alternating order B,A,B,A,B, with every
-- cross-side arc reversed. This is a regular tournament on five vertices.
def arc (i j : Nat) : Bool := i != j && xor (i < j) (i % 2 != j % 2)
def invert (mask i j : Nat) : Bool := xor (arc i j) (i != j && mask.testBit i && mask.testBit j)
abbrev cyc (mask i j k : Nat) : Prop := invert mask i j = true ∧ invert mask j k = true ∧ invert mask k i = true

theorem tournament : ∀ i j : Fin 5, i ≠ j → arc i.val j.val = !(arc j.val i.val) := by decide
theorem regular : ∀ i : Fin 5, (List.range 5).countP (arc i.val) = 2 := by decide
theorem no_rank_one_decycling : ∀ mask : Fin 32, ∃ i j k : Fin 5, cyc mask.val i.val j.val k.val := by decide

#print axioms tournament
#print axioms regular
#print axioms no_rank_one_decycling

end DijoinSymmetryWitness
