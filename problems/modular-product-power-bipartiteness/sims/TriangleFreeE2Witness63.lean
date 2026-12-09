import Std

namespace TriangleFreeE2Witness63

-- Linear classes are indexed by binary masks: X=1, Y=2, Z=4.
def bit (x : Fin 8) (i : Nat) : Bool := x.val.testBit i

-- The nonzero even quartic images, in coordinates (1,0),(0,1), are
-- Z^4 = (1,0), X^2 Z^2 = (1,0), X^2 Y^2 = (0,1).
def out1 (x y : Fin 8) : Bool :=
  Bool.xor (bit x 2 && bit y 2)
    (Bool.xor (bit x 0 && bit y 2) (bit x 2 && bit y 0))
def out2 (x y : Fin 8) : Bool :=
  Bool.xor (bit x 0 && bit y 1) (bit x 1 && bit y 0)
def adj (x y : Fin 8) : Bool := out1 x y && out2 x y

theorem no_diagonal : ∀ x : Fin 8, adj x x = false := by decide

theorem no_triangle : ∀ x y z : Fin 8,
    adj x y = true → adj y z = true → adj z x = false := by decide

theorem witness_cycle :
    adj 1 6 = true ∧ adj 6 3 = true ∧ adj 3 5 = true ∧
    adj 5 7 = true ∧ adj 7 1 = true := by decide

theorem no_bipartition : ∀ f : Fin 8 → Bool,
    ¬ (∀ x y : Fin 8, adj x y = true → f x ≠ f y) := by
  intro f h
  have h1 := h 1 6 (by decide)
  have h2 := h 6 3 (by decide)
  have h3 := h 3 5 (by decide)
  have h4 := h 5 7 (by decide)
  have h5 := h 7 1 (by decide)
  cases a : f 1 <;> cases b : f 6 <;> cases c : f 3 <;>
    cases d : f 5 <;> cases e : f 7 <;> simp_all

end TriangleFreeE2Witness63
#print axioms TriangleFreeE2Witness63.no_diagonal
#print axioms TriangleFreeE2Witness63.no_triangle
#print axioms TriangleFreeE2Witness63.witness_cycle
#print axioms TriangleFreeE2Witness63.no_bipartition
