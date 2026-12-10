import Std

namespace TightFamily15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
abbrev C := Fin 15
abbrev BM := C → C → Bool

def table : List (List Nat) := [
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [2,1,8,4,32,16,128,64,512,256,2048,1024,8192,16384,4096],
  [24576,768,24,6,16385,192,48,12,3,384,96,12288,3072,6144,1536],
  [140,1120,16401,21504,16898,10241,140,14336,672,14336,273,770,1120,266,84],
  [4704,9249,16673,4688,9226,16645,6784,11266,18564,4184,8218,17792,609,30,2436],
  [18880,9752,9362,9362,4681,4681,9752,4135,3218,4135,18880,24868,18724,18724,4681],
  [17010,15617,31745,14980,15617,1358,17073,350,17521,1421,15008,21168,16506,910,10318],
  [254,508,1016,2032,4064,8128,16256,32512,32257,31747,30727,28687,24607,16447,127],
  [31912,3932,7507,3415,26158,25246,11806,20791,23629,20918,30921,13281,25569,7137,9914],
  [15694,31857,17787,16261,32417,17759,15246,31346,17150,15757,31409,17150,11599,22449,1022],
  [28632,23405,7899,23015,23015,28632,28086,13887,14043,28086,29549,13887,28086,23405,14043],
  [31706,22509,16314,24502,15339,28381,12221,32318,21247,29935,27637,30047,28023,23903,16355],
  [32494,32501,32627,32627,32683,31647,31647,32095,31997,15869,11263,18431,18431,22526,16366],
  [32764,32764,32755,32755,32719,32719,32575,32575,31999,31999,29695,29695,12287,20479,8191],
  [32766,32765,32763,32759,32751,32735,32703,32639,32511,32255,31743,30719,28671,24575,16383]]
def M (r : C) : BM := fun x y => ((table[r.val]?.getD [])[x.val]?.getD 0).testBit y.val
def blocked (A : BM) (x y : C) : Bool := decide (x ≠ y) && !A x y

def bc (f : C → Bool) : Nat := ((List.finRange 15).map (fun i => if f i then 1 else 0)).sum

def cost (A B : BM) (x z : C) : Nat := bc (fun y => A x y && blocked B y z)

def budget (r t : C) : Nat := r.val * (14-t.val) / 15

def tight (r t : C) : Bool := r.val * (14-t.val) % 15 == 0

def labels : List C := List.finRange 15
theorem all_fin {p : C → Bool} (h : labels.all p = true) (x : C) : p x = true :=
  List.all_eq_true.mp h x (List.mem_finRange x)

theorem diag_check : labels.all (fun r => labels.all (fun x => !M r x x)) = true := by decide
theorem row_check : labels.all (fun r => labels.all (fun x => bc (M r x) == r.val)) = true := by decide
theorem blocked_check : labels.all (fun r => labels.all (fun z => bc (fun x => blocked (M r) x z) == 14-r.val)) = true := by decide

theorem diagonals : ∀ r x : C, M r x x = false := by
  intro r x; have h := all_fin (all_fin diag_check r) x; simpa using h
theorem row_widths : ∀ r x : C, bc (M r x) = r.val := by
  intro r x; exact beq_iff_eq.mp (all_fin (all_fin row_check r) x)
theorem blocked_widths : ∀ r z : C, bc (fun x => blocked (M r) x z) = 14-r.val := by
  intro r z; exact beq_iff_eq.mp (all_fin (all_fin blocked_check r) z)

def checkPair (r t : C) : Bool :=
  labels.all (fun x => labels.all (fun z => cost (M r) (M t) x z == budget r t))

def checkRow (r : C) : Bool := labels.all (fun t => (r == 0 || t == 14 || !tight r t) || checkPair r t)

theorem cap_check_0 : checkRow 0 = true := by decide
theorem cap_check_1 : checkRow 1 = true := by decide
theorem cap_check_2 : checkRow 2 = true := by decide
theorem cap_check_3 : checkRow 3 = true := by decide
theorem cap_check_4 : checkRow 4 = true := by decide
theorem cap_check_5 : checkRow 5 = true := by decide
theorem cap_check_6 : checkRow 6 = true := by decide
theorem cap_check_7 : checkRow 7 = true := by decide
theorem cap_check_8 : checkRow 8 = true := by decide
theorem cap_check_9 : checkRow 9 = true := by decide
theorem cap_check_10 : checkRow 10 = true := by decide
theorem cap_check_11 : checkRow 11 = true := by decide
theorem cap_check_12 : checkRow 12 = true := by decide
theorem cap_check_13 : checkRow 13 = true := by decide
theorem cap_check_14 : checkRow 14 = true := by decide

theorem cap_check_all (r : C) : checkRow r = true := by
  have h : r.val = 0 ∨ r.val = 1 ∨ r.val = 2 ∨ r.val = 3 ∨ r.val = 4 ∨ r.val = 5 ∨ r.val = 6 ∨ r.val = 7 ∨ r.val = 8 ∨ r.val = 9 ∨ r.val = 10 ∨ r.val = 11 ∨ r.val = 12 ∨ r.val = 13 ∨ r.val = 14 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h
  · have hr : r = 0 := Fin.ext h; rw [hr]; exact cap_check_0
  · have hr : r = 1 := Fin.ext h; rw [hr]; exact cap_check_1
  · have hr : r = 2 := Fin.ext h; rw [hr]; exact cap_check_2
  · have hr : r = 3 := Fin.ext h; rw [hr]; exact cap_check_3
  · have hr : r = 4 := Fin.ext h; rw [hr]; exact cap_check_4
  · have hr : r = 5 := Fin.ext h; rw [hr]; exact cap_check_5
  · have hr : r = 6 := Fin.ext h; rw [hr]; exact cap_check_6
  · have hr : r = 7 := Fin.ext h; rw [hr]; exact cap_check_7
  · have hr : r = 8 := Fin.ext h; rw [hr]; exact cap_check_8
  · have hr : r = 9 := Fin.ext h; rw [hr]; exact cap_check_9
  · have hr : r = 10 := Fin.ext h; rw [hr]; exact cap_check_10
  · have hr : r = 11 := Fin.ext h; rw [hr]; exact cap_check_11
  · have hr : r = 12 := Fin.ext h; rw [hr]; exact cap_check_12
  · have hr : r = 13 := Fin.ext h; rw [hr]; exact cap_check_13
  · have hr : r = 14 := Fin.ext h; rw [hr]; exact cap_check_14

theorem zero_check : labels.all (fun x => labels.all (fun y => !M 0 x y)) = true := by decide
theorem full_check : labels.all (fun y => labels.all (fun z => !blocked (M 14) y z)) = true := by decide
theorem zero_entry (x y : C) : M 0 x y = false := by
  have h := all_fin (all_fin zero_check x) y; simpa using h
theorem full_block (y z : C) : blocked (M 14) y z = false := by
  have h := all_fin (all_fin full_check y) z; simpa using h

theorem tight_caps : ∀ r t : C, tight r t = true → ∀ x z : C,
    cost (M r) (M t) x z = budget r t := by
  intro r t ht x z
  by_cases hr : r = 0
  · subst r
    have hz : (List.map (fun _ : C => (0 : Nat)) (List.finRange 15)).sum = 0 := by decide
    simp [cost, bc, zero_entry, budget, hz]
  by_cases ht14 : t = 14
  · subst t
    have hz : (List.map (fun _ : C => (0 : Nat)) (List.finRange 15)).sum = 0 := by decide
    have h14 : (14 : C).val = 14 := rfl
    simp [cost, bc, full_block, budget, hz, h14]
  have hh := all_fin (cap_check_all r) t
  have hp : checkPair r t = true := by simpa [hr, ht14, ht] using hh
  exact beq_iff_eq.mp (all_fin (all_fin hp x) z)

/-- The actual local predicates. There are N+2 vertices and N+1 edge states. -/
def left (w : Nat → C) (x y : C) : Bool := blocked (M (w 0)) x y
def middle (w : Nat → C) (i : Nat) (x y z : C) : Bool := M (w i) x y && blocked (M (w (i+1))) y z
def right (w : Nat → C) (N : Nat) (x y : C) : Bool := M (w N) x y

/-- Every proper coloring has at least one correct guess. -/
theorem literal_win (w : Nat → C) (N : Nat) (c : Nat → C)
    (proper : ∀ i, i ≤ N → c i ≠ c (i+1)) :
    left w (c 0) (c 1) = true ∨
    (∃ i, i < N ∧ middle w i (c i) (c (i+1)) (c (i+2)) = true) ∨
    right w N (c N) (c (N+1)) = true := by
  by_cases hL : left w (c 0) (c 1) = true
  · exact Or.inl hL
  by_cases hM : ∃ i, i < N ∧ middle w i (c i) (c (i+1)) (c (i+2)) = true
  · exact Or.inr (Or.inl hM)
  right; right
  have h : ∀ i, i ≤ N → M (w i) (c i) (c (i+1)) = true := by
    intro i
    induction i with
    | zero =>
      intro hi
      have hp := proper 0 hi
      simpa [left, blocked, hp] using hL
    | succ i ih =>
      intro hi
      have prev := ih (by omega)
      have hp := proper (i+1) hi
      have miss : ¬ middle w i (c i) (c (i+1)) (c (i+2)) = true := by
        intro hh; exact hM ⟨i, by omega, hh⟩
      simpa [middle, blocked, prev, hp] using miss
  exact h N (Nat.le_refl N)

/-- Complete all-length tight-family certificate with literal guess counts. -/
theorem literal_tight_family (w : Nat → C) (N : Nat)
    (ht : ∀ i, i < N → tight (w i) (w (i+1)) = true) :
    (∀ y : C, bc (fun x => left w x y) = 14-(w 0).val) ∧
    (∀ i, i < N → ∀ x z : C, bc (fun y => middle w i x y z) = budget (w i) (w (i+1))) ∧
    (∀ x : C, bc (right w N x) = (w N).val) ∧
    (∀ c : Nat → C, (∀ i, i ≤ N → c i ≠ c (i+1)) →
      left w (c 0) (c 1) = true ∨
      (∃ i, i < N ∧ middle w i (c i) (c (i+1)) (c (i+2)) = true) ∨
      right w N (c N) (c (N+1)) = true) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro y; exact blocked_widths (w 0) y
  · intro i hi x z; exact tight_caps (w i) (w (i+1)) (ht i hi) x z
  · intro x; exact row_widths (w N) x
  · intro c proper; exact literal_win w N c proper

#print axioms diagonals
#print axioms row_widths
#print axioms blocked_widths
#print axioms tight_caps
#print axioms literal_win
#print axioms literal_tight_family
end TightFamily15
