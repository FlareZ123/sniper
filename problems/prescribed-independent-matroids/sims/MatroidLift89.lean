import Std

namespace MatroidLift89

def labels : List Nat := [1, 3, 4, 5, 2, 6]
def sumMask (m : Nat) : Nat :=
  (List.range 6).foldl (fun s i => if m.testBit i then s ^^^ labels[i]! else s) 0

def uniqueDependency (cycle dep : Nat) : Prop :=
  sumMask dep = 0 ∧ dep &&& cycle = dep ∧ dep ≠ 0 ∧
  ∀ m : Fin 64, m.val ≠ 0 → m.val &&& cycle = m.val → sumMask m.val = 0 → m.val = dep

theorem cycle01 : uniqueDependency 15 13 := by unfold uniqueDependency; decide +kernel
theorem cycle02 : uniqueDependency 51 19 := by unfold uniqueDependency; decide +kernel
theorem cycle12 : uniqueDependency 60 52 := by unfold uniqueDependency; decide +kernel

def dependencyCombination (m : Nat) : Nat :=
  (if m.testBit 0 then 13 else 0) ^^^
  (if m.testBit 1 then 19 else 0) ^^^
  (if m.testBit 2 then 52 else 0)
theorem independentDependencies : ∀ m : Fin 8, m.val ≠ 0 → dependencyCombination m.val ≠ 0 := by decide +kernel

theorem twentyFiveSparseDeletion : ∀ d : Fin 6, 3 ≤ d.val →
    255 - d.val ≥ 250 ∧ 276 - (255 - d.val) ≤ 26 ∧ 26 ≤ 2 * 24 - 8 := by decide +kernel

#print axioms cycle01
#print axioms cycle02
#print axioms cycle12
#print axioms independentDependencies
#print axioms twentyFiveSparseDeletion

end MatroidLift89
