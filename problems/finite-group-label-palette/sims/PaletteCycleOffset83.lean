import Std
namespace PaletteCycleOffset83

-- A relation on {0,1} is the four-bit mask of its ordered pairs.
def rel (m x y : Nat) : Bool := m.testBit (2*x+y)
def fullProj (m : Nat) : Bool :=
  ([0,1].all fun x => [0,1].any fun y => rel m x y) &&
  ([0,1].all fun y => [0,1].any fun x => rel m x y)
def size (m : Nat) : Nat := ((List.range 4).filter fun i => m.testBit i).length
def compose (m n : Nat) : Nat :=
  ((List.range 4).filter (fun i => [0,1].any fun y => rel m (i/2) y && rel n y (i%2))).foldl (fun z i => z + 2^i) 0
def hasDiag (m : Nat) : Bool := rel m 0 0 || rel m 1 1

theorem full_projection_composes : (List.range 16).all (fun m => (List.range 16).all (fun n =>
  !(fullProj m && fullProj n) || fullProj (compose m n))) = true := by decide

theorem three_entry_composes : (List.range 16).all (fun m => (List.range 16).all (fun n =>
  !(fullProj m && fullProj n && (size m >= 3 || size n >= 3)) || size (compose m n) >= 3)) = true := by decide

theorem three_entry_diagonal : (List.range 16).all (fun m => !(size m >= 3) || hasDiag m) = true := by decide

def allowed (a b : Nat) : Nat :=
  ((List.range 4).filter (fun i => (a+i/2)%4 != (b+i%2)%4)).foldl (fun z i => z + 2^i) 0

theorem exact_comparison_relation : (List.range 4).all (fun a => (List.range 4).all (fun b =>
  fullProj (allowed a b) && (if a==b then allowed a b == 6 else size (allowed a b) >= 3))) = true := by decide

-- Rounded external counts give offset intervals shifted by 2 on a mixed edge.
theorem mixed_offset_intervals : (List.range 4).all (fun a => [0,1].all (fun x => [0,1].all (fun y =>
  (a+x)%4 != (a+2+y)%4))) = true := by decide

#print axioms full_projection_composes
#print axioms three_entry_composes
#print axioms three_entry_diagonal
#print axioms exact_comparison_relation
#print axioms mixed_offset_intervals
end PaletteCycleOffset83
