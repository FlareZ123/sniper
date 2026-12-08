import Std
namespace DirectorC4Seven
abbrev C := Fin 7
-- In row i, column d, list of two offsets from left neighbor.
def offsets : Fin 4 → Fin 7 → List C := fun i d =>
  (#[#[[5,6],[3,6],[4,6],[1,5],[2,6],[3,4],[4,5]],
      #[[4,6],[3,6],[4,6],[1,5],[1,6],[3,4],[3,4]],
      #[[4,6],[4,6],[1,6],[1,6],[1,6],[4,6],[4,5]],
      #[[5,6],[5,6],[5,6],[5,6],[5,6],[4,6],[4,5]]] : Array (Array (List C)))[i.val]![d.val]!
def rule (i : Fin 4) (left right : C) : List C :=
  (offsets i (right-left)).map (fun d => left+d)
theorem budget : ∀ i : Fin 4, ∀ left right : C, (rule i left right).length ≤ 2 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem winning : ∀ a b c d : C, a ≠ b → b ≠ c → c ≠ d → d ≠ a →
  (rule 0 d b).contains a = true ∨ (rule 1 a c).contains b = true ∨ (rule 2 b d).contains c = true ∨ (rule 3 c a).contains d = true := by decide
#print axioms budget
#print axioms winning
end DirectorC4Seven
