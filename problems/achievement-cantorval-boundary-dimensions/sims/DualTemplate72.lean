import Std

/- Exact finite two-colour template with a binary-achievable boundary.
   2 represents a recursively mixed cell; 0 and 1 pure open cells. -/
def word : List Nat := [2,0,2,1,1,2,0,2]
def label (i : Nat) : Nat := word[i % 8]!
def refined (i : Nat) : Nat :=
  if label (i / 8) = 2 then label i else label (i / 8)
def mask0 : List Nat := [0,5,7,8,9,11,16,40,45,47,48,49,51,56]
def mask1 : List Nat := [0,16,21,23,24,25,26,27,28,29,30,31,32,33,35,40,56]
def mask (c : Nat) : List Nat := if c = 0 then mask0 else mask1

def covers (c j k : Nat) : Bool :=
  (mask c).any fun d => d <= j && j < d+8 && label (j-d) == k

theorem masks_no_opposite : ∀ c : Fin 2, ∀ j : Fin 64,
    ∀ d : Fin 57, d.val ∈ mask c.val → d.val ≤ j.val → j.val < d.val+8 →
      (label (j.val-d.val) = c.val → refined j.val = c.val) ∧
      (label (j.val-d.val) = 2 → refined j.val ≠ 1-c.val) := by decide

theorem full_cells_cover : ∀ c : Fin 2, ∀ j : Fin 64,
    refined j.val = c.val → covers c.val j.val c.val = true := by decide

theorem mixed_cells_cover : ∀ c : Fin 2, ∀ j : Fin 64,
    refined j.val = 2 → covers c.val j.val 2 = true := by decide

def subsums : List Nat → List Nat
| [] => [0]
| a::as => let d := subsums as; d ++ d.map (a+·)

theorem binary_boundary : (subsums [2,5]) = [0,5,2,7] := by decide

#print axioms masks_no_opposite
#print axioms full_cells_cover
#print axioms mixed_cells_cover
#print axioms binary_boundary
