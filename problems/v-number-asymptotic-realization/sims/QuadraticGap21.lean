import Std
namespace QuadraticGap21

def next (i : Fin 5) : Fin 5 := (i+1)
def prev (i : Fin 5) : Fin 5 := (i+4)
def adj (i j : Fin 5) : Bool := next i == j || prev i == j
def has (m : Fin 32) (i : Fin 5) : Bool := (m.val / 2^i.val) % 2 == 1
def independent (m : Fin 32) : Prop := ∀ i j : Fin 5, has m i = true -> has m j = true -> adj i j = false
def cover (m : Fin 32) : Prop := ∀ i : Fin 5, has m i = true ∨ has m (next i) = true
instance (m : Fin 32) : Decidable (independent m) := inferInstanceAs (Decidable (∀ i j : Fin 5, has m i = true -> has m j = true -> adj i j = false))
instance (m : Fin 32) : Decidable (cover m) := inferInstanceAs (Decidable (∀ i : Fin 5, has m i = true ∨ has m (next i) = true))

-- A triangle-free cycle-neighborhood cannot meet every cycle edge.
theorem noIndependentCover : ∀ m : Fin 32, independent m -> ¬ cover m := by decide

-- Every nonadjacent distinct pair is the neighborhood of a unique type.
theorem pairType : ∀ i j : Fin 5, i ≠ j -> adj i j = false ->
    ∃ t : Fin 5, (i = prev t ∧ j = next t) ∨ (i = next t ∧ j = prev t) := by decide

-- Types other than consecutive types share a cycle neighbor.
theorem typeOverlap : ∀ i j : Fin 5, adj i j = false ->
    ∃ k : Fin 5, adj i k = true ∧ adj j k = true := by decide

-- A single cycle neighbor misses the opposite edge.
theorem singleGap : ∀ i : Fin 5, ∃ u v : Fin 5,
    i ≠ u ∧ i ≠ v ∧ adj u v = true ∧ adj i u = false ∧ adj i v = false := by decide

-- If consecutive types lack their mutual edge, these cycle witnesses form a gap.
theorem consecutiveGap : ∀ i : Fin 5,
    let j := next i
    let u := prev i
    let v := next j
    i ≠ j ∧ i ≠ u ∧ i ≠ v ∧ j ≠ u ∧ j ≠ v ∧ u ≠ v ∧
      adj i u = true ∧ adj j v = true ∧ adj u v = false ∧
      adj i v = false ∧ adj j u = false := by decide

-- The three complementary types cover every edge of the cycle.
theorem pathCover : ∀ i j : Fin 5, adj i j = true ->
    (i ≠ 0 ∧ i ≠ 2) ∨ (j ≠ 0 ∧ j ≠ 2) := by decide

#print axioms noIndependentCover
#print axioms pairType
#print axioms typeOverlap
#print axioms singleGap
#print axioms consecutiveGap
#print axioms pathCover
end QuadraticGap21
