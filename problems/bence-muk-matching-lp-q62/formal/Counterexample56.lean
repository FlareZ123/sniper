import PrefixObjective39
import Witness56
namespace BenceMuk39
set_option maxRecDepth 4096
set_option maxHeartbeats 400000
attribute [local irreducible] edges dpCount goodCount

def w56 : List Nat → Nat := weight p56 169

theorem feasible56 : feasible w56 169 56 := weight_feasible p56 169 56

theorem objective56 : ((edges 169 56).map w56).sum = 4475649313427403058563493025856890005797717307 := by
  have h := objective_identity p56 169 56
  rw [exact56.2.2.2.1,exact56.2.2.2.2,exact56.2.2.1,exact56.1] at h
  change objective p56 169 56 = _
  have hnum : 2354324899954557063534948563878164057799633147 + 2691083946624818869013067826166737750198918680 = 4475649313427403058563493025856890005797717307 + 522547534088379560493066033904384824127169280 + 47211999063593313491457330283626978073665240 := by decide
  exact Nat.add_right_cancel (Nat.add_right_cancel (h.trans hnum))

theorem exact_target56 : (edges 169 56).length - (edges 167 56).length = 1491508065091862134502311753753162342812418440 := by
  have hN := (count_all 169 56).symm.trans exact56.1
  have hM := (count_all 167 56).symm.trans exact56.2.1
  rw [hN,hM]

theorem counterexample56 : ∃ w : List Nat → Nat,
  feasible w 169 56 ∧
  3*((edges 169 56).length-(edges 167 56).length) < ((edges 169 56).map w).sum := by
  refine ⟨w56,feasible56,?_⟩
  rw [exact_target56,objective56]
  decide +kernel

#print axioms feasible56
#print axioms objective56
#print axioms exact_target56
#print axioms counterexample56
end BenceMuk39
