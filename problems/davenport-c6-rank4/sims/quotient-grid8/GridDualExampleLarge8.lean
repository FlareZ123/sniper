import GridDualCore8
namespace GridDual8
namespace LargeExample
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def sizes : List Nat := [1, 1, 1, 4, 1, 1, 1, 1, 3, 1, 3, 1, 4, 4, 4, 4, 3]
def types : List Nat := [4, 5, 6, 7, 7, 8, 9, 10, 11, 12, 13, 14, 15, 15, 15, 15, 15]
def projected : List Nat := [1, 1, 5, 5, 5, 25, 25, 31, 31, 26, 26, 30, 30, 30, 30, 30, 30]
def free : List Nat := [0, 1, 2, 4, 5, 6, 7, 9, 10, 11, 13, 14, 15, 16]
def rows : List (List Nat × F) := [
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 4, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 4, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 1, 4, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 4, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 3, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 3, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 2, 3, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 3, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 2, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 3, 2, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 2, 2, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 4, 1, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 1, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 0, 2, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 4, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 4, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 2, 4, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 4, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 3, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 3, 3, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 2, 3, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 4, 2, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 2, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 1, 1, 0], 3),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 4, 0, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 3, 4, 0, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 2, 4, 0, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 4, 3, 0, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 3, 0, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 2, 0, 0], 1),
  ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], 4)]
def valid (k : List Nat) : Bool :=
  k.length == sizes.length && (List.range sizes.length).all (fun j => k.getD j 9 ≤ sizes.getD j 0) &&
  ((List.range sizes.length).foldl (fun b j => if k.getD j 0 % 2 == 1 then b ^^^ types.getD j 0 else b) 0 == 0) &&
  (List.range 3).all (fun d => ((List.range sizes.length).foldl (fun s j => s + k.getD j 0 * (projected.getD j 0 / 5^d % 5)) 0) % 5 == 0)
def target (k : List Nat) : F := if k.all (· == 0) || k == sizes then 1 else 0
def coord (k : List Nat) (i : Nat) : F := Fin.ofNat 5 (k.getD i 0 + 5 - (3 * sizes.getD i 0)%5)
def eval (k : List Nat) (m : List Nat) : F := m.foldl (fun v i => v * coord k i) 1
def moments (m : List Nat) : F := sumF (rows.map (fun (k,w) => w * eval k m))
def mons2 : List (List Nat) := free.flatMap fun i => (free.filter (i ≤ ·)).map fun j => [i,j]
def mons4at (i : Nat) : List (List Nat) := (free.filter (i ≤ ·)).flatMap fun j =>
  (free.filter (j ≤ ·)).flatMap fun k => (free.filter (k ≤ ·)).map fun l => [i,j,k,l]
def mons : List (List Nat) := [[]] ++ mons2 ++ free.flatMap mons4at

theorem rows_valid : rows.all (fun r => valid r.1) = true := by decide
theorem rhs_nonzero : sumF (rows.map (fun (k,w) => w * target k)) ≠ 0 := by decide
theorem zero0 : moments [] = 0 := by decide
theorem zero2 : mons2.all (fun m => moments m == 0) = true := by decide
theorem zero4_0 : (mons4at 0).all (fun m => moments m == 0) = true := by decide
theorem zero4_1 : (mons4at 1).all (fun m => moments m == 0) = true := by decide
theorem zero4_2 : (mons4at 2).all (fun m => moments m == 0) = true := by decide
theorem zero4_4 : (mons4at 4).all (fun m => moments m == 0) = true := by decide
theorem zero4_5 : (mons4at 5).all (fun m => moments m == 0) = true := by decide
theorem zero4_6 : (mons4at 6).all (fun m => moments m == 0) = true := by decide
theorem zero4_7 : (mons4at 7).all (fun m => moments m == 0) = true := by decide
theorem zero4_9 : (mons4at 9).all (fun m => moments m == 0) = true := by decide
theorem zero4_10 : (mons4at 10).all (fun m => moments m == 0) = true := by decide
theorem zero4_11 : (mons4at 11).all (fun m => moments m == 0) = true := by decide
theorem zero4_13 : (mons4at 13).all (fun m => moments m == 0) = true := by decide
theorem zero4_14 : (mons4at 14).all (fun m => moments m == 0) = true := by decide
theorem zero4_15 : (mons4at 15).all (fun m => moments m == 0) = true := by decide
theorem zero4_16 : (mons4at 16).all (fun m => moments m == 0) = true := by decide
theorem all_moments (m : List Nat) (hm : m ∈ mons) : moments m = 0 := by
  simp only [mons, List.mem_append, List.mem_singleton] at hm
  rcases hm with (h|h)|h
  · subst m; exact zero0
  · exact of_decide_eq_true (List.all_eq_true.mp zero2 m h)
  · rcases List.mem_flatMap.mp h with ⟨i,hi,hm⟩
    have hi' : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 := by
      simpa [free] using hi
    rcases hi' with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst i
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_0 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_1 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_2 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_4 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_5 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_6 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_7 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_9 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_10 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_11 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_13 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_14 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_15 m hm)
    · exact of_decide_eq_true (List.all_eq_true.mp zero4_16 m hm)

-- This is an actual contradiction for every polynomial in the indicated
-- degree-four even span, not just a numerical matrix rank report.
theorem no_interpolant (terms : List (List Nat × F))
    (hs : ∀ t ∈ terms, t.1 ∈ mons)
    (hv : ∀ r ∈ rows, value terms eval r.1 = target r.1) : False := by
  apply dual_contradiction rows terms eval target
  · intro m hm; exact all_moments m.1 (hs m hm)
  · exact hv
  · exact rhs_nonzero

#print axioms rows_valid
#print axioms no_interpolant
end LargeExample
end GridDual8
