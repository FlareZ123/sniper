import Std

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def table : List (List Nat) := [
  [3, 4, 5],
  [4, 7, 8],
  [6, 19, 21],
  [0, 4, 6],
  [0, 1, 3],
  [0, 14, 16],
  [2, 3, 7],
  [1, 6, 8],
  [1, 7, 10],
  [10, 11, 12],
  [8, 9, 11],
  [9, 10, 13],
  [9, 14, 15],
  [11, 14, 17],
  [5, 12, 13],
  [12, 17, 18],
  [5, 26, 28],
  [13, 15, 19],
  [15, 21, 23],
  [2, 17, 20],
  [19, 23, 25],
  [2, 18, 22],
  [21, 33, 35],
  [18, 20, 24],
  [23, 26, 27],
  [20, 26, 29],
  [16, 24, 25],
  [24, 29, 30],
  [16, 34, 35],
  [25, 27, 30],
  [27, 29, 32],
  [32, 33, 34],
  [30, 31, 33],
  [22, 31, 32],
  [28, 31, 35],
  [22, 28, 34]
]

def adj (v : Nat) : List Nat := (table[v]?).getD []

def validExt (start curr : Nat) (used : List Nat) : List Nat → Prop
  | [] => start ∈ adj curr
  | v :: tail => v ∈ adj curr ∧ v ∉ used ∧ validExt start v (v :: used) tail

def walkExt (start curr : Nat) (used : List Nat) : Nat → Bool
  | 0 => (adj curr).contains start
  | fuel + 1 => (adj curr).any fun v => !(used.contains v) && walkExt start v (v :: used) fuel

theorem walkExt_complete (start curr : Nat) (used tail : List Nat)
    (h : validExt start curr used tail) : walkExt start curr used tail.length = true := by
  induction tail generalizing curr used with
  | nil =>
    simpa [validExt, walkExt] using h
  | cons v tail ih =>
    simp only [validExt] at h
    simp only [List.length_cons, walkExt, List.any_eq_true, Bool.and_eq_true,
      Bool.not_eq_true'] 
    exact ⟨v, h.1, by simpa using h.2.1, ih v (v :: used) h.2.2⟩

def cycleCheck (n : Nat) : Bool :=
  (List.range 36).any fun s => walkExt s s [s] (n-1)

theorem cycleCheck4 : cycleCheck 4 = false := by decide

theorem cycleCheck8 : cycleCheck 8 = false := by decide

theorem no_cycle (n start : Nat) (tail : List Nat) (hs : start < 36)
    (hlen : tail.length = n-1) (hn : n = 4 ∨ n = 8) :
    ¬ validExt start start [start] tail := by
  intro h
  have hw := walkExt_complete start start [start] tail h
  rw [hlen] at hw
  have hc : cycleCheck n = true := by
    simp only [cycleCheck, List.any_eq_true, List.mem_range]
    exact ⟨start, hs, hw⟩
  rcases hn with h4 | h8
  · rw [h4, cycleCheck4] at hc; contradiction
  · rw [h8, cycleCheck8] at hc; contradiction

def graphCheck : Bool := (List.range 36).all fun v =>
  (adj v).length == 3 && (adj v).Nodup && (adj v).all fun w =>
    w < 36 && v != w && (adj w).contains v

def liveAt (k : Nat) : List Nat := (List.range k).filter fun v => (adj v).any fun w => k ≤ w

def widthCheck : Bool := (List.range 37).all fun k => (liveAt k).length ≤ 4

theorem graph_ok : graphCheck = true := by decide

theorem width_ok : widthCheck = true := by decide

theorem cut_bound (k : Nat) (hk : k ≤ 36) : (liveAt k).length ≤ 4 := by
  have h := width_ok
  simp only [widthCheck, List.all_eq_true, List.mem_range, decide_eq_true_eq] at h
  exact h k (by omega)

def c16 : List Nat := [21,22,35,28,34,31,33,32,30,27,29,25,26,24,23]
theorem cycle16_ok : c16.length = 15 ∧ validExt 18 18 [18] c16 := by
  constructor
  · decide
  · simp [c16, validExt, adj, table]

#print axioms walkExt_complete
#print axioms no_cycle
#print axioms graph_ok
#print axioms cut_bound
#print axioms cycle16_ok

def minorParts : List (List Nat) := [
  [0,5,14,16,20,24,25,26,27,28,29,30,31,32,33,34],
  [1,4,7,8,9,10], [2,3,6,18,21,22,23,35], [11,13,17,19], [12,15]
]

def grow (allowed seen : List Nat) : List Nat :=
  allowed.filter fun v => seen.contains v || (adj v).any seen.contains

def flood (allowed : List Nat) (fuel : Nat) (seen : List Nat) : List Nat :=
  match fuel with
  | 0 => seen
  | f+1 => flood allowed f (grow allowed seen)

def connectedCheck (allowed : List Nat) : Bool :=
  match allowed with
  | [] => false
  | v :: _ => (flood allowed allowed.length [v]).length == allowed.length

def adjacentParts (A B : List Nat) : Bool :=
  A.any fun v => (adj v).any B.contains

def minorCheck : Bool :=
  minorParts.length == 5 && minorParts.flatten.Nodup &&
  minorParts.flatten.length == 36 && minorParts.flatten.all (· < 36) &&
  minorParts.all connectedCheck &&
  (minorParts.zipIdx).all fun (A,i) =>
    (minorParts.zipIdx).all fun (B,j) => i == j || adjacentParts A B

theorem minor_ok : minorCheck = true := by decide

#print axioms minor_ok
