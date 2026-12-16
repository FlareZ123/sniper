import Std

namespace PaletteLocal23

def bit (m i : Nat) : Nat := m / 2^i % 2

def centerCount (x : Nat) : Nat := bit x 0 + bit x 1 + bit x 2

def starFits (p g x : Nat) : Bool :=
  (centerCount x % 2 == 1 - bit p 0) &&
  (List.range 3).all (fun i =>
    (bit x i == bit p (i+1)) ||
    ((bit x i + bit g (i+1)) % 2 == (centerCount x / 2 + bit g 0) % 2))

def starSolvable (p g : Nat) : Bool :=
  (List.range 8).any (starFits p g)

def equalNeighborCount (p : Nat) : Nat :=
  ((List.range 3).filter (fun i => bit p (i+1) == bit p 0)).length

theorem connected_cubic_failure : ∀ p g : Fin 16,
    starSolvable p.val g.val = false → equalNeighborCount p.val = 1 := by
  decide

theorem connected_cubic_failure_count :
    ((List.range 16).flatMap (fun p =>
      (List.range 16).filterMap (fun g =>
        if starSolvable p g then none else some (p,g)))).length = 12 := by
  decide

#print axioms connected_cubic_failure
#print axioms connected_cubic_failure_count
end PaletteLocal23
