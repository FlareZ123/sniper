import Std

namespace SharpElementaryTwo17

-- The integer labels are base-p coordinate vectors, least significant digit first.
def addDigits (p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | d+1, x, y => ((x % p + y % p) % p) + p * addDigits p d (x/p) (y/p)

def subDigits (p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | d+1, x, y => ((x % p + p - y % p) % p) + p * subDigits p d (x/p) (y/p)

def differences (p d : Nat) (A : List Nat) : List Nat :=
  A.flatMap fun a => A.map fun a' => subDigits p d a a'

def mask : List Nat → Nat
  | [] => 0
  | x :: xs => 2^x ||| mask xs

theorem mask_mem (xs : List Nat) (i : Nat) : (mask xs).testBit i = true ↔ i ∈ xs := by
  induction xs with
  | nil => simp [mask]
  | cons x xs ih =>
    simp only [mask, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq, ih, List.mem_cons]
    exact or_congr eq_comm Iff.rfl

def independent (p d : Nat) (A B : List Nat) : Bool :=
  let D := mask (differences p d A)
  B.all fun b => B.all fun c => b == c || !(D.testBit (subDigits p d b c))

def covered (p d : Nat) (A B : List Nat) : Bool :=
  let D := differences p d A
  let DB := D.flatMap fun x => B.map fun b => addDigits p d x b
  mask DB == 2^(p^d)-1

def bounded (n : Nat) (A : List Nat) : Bool := A.all fun a => a < n

def Witness (p d k : Nat) (A B C : List Nat) : Prop :=
  A.Nodup ∧ B.Nodup ∧ C.Nodup ∧ A.length = k ∧ B.length ≠ C.length ∧
  bounded (p^d) A = true ∧ bounded (p^d) B = true ∧ bounded (p^d) C = true ∧
  independent p d A B = true ∧ independent p d A C = true ∧
  covered p d A B = true ∧ covered p d A C = true

theorem diff_mem_iff (p d : Nat) (A : List Nat) (x : Nat) :
    x ∈ differences p d A ↔ ∃ a ∈ A, ∃ a' ∈ A, subDigits p d a a' = x := by
  simp [differences, List.mem_flatMap, List.mem_map]

theorem independent_sound {p d : Nat} {A B : List Nat}
    (h : independent p d A B = true) {b c : Nat} (hb : b ∈ B) (hc : c ∈ B)
    (hne : b ≠ c) {a a' : Nat} (ha : a ∈ A) (ha' : a' ∈ A) :
    subDigits p d b c ≠ subDigits p d a a' := by
  unfold independent at h
  have h1 := (List.all_eq_true.mp h) b hb
  have h2 := (List.all_eq_true.mp h1) c hc
  intro heq
  have hm : subDigits p d b c ∈ differences p d A :=
    (diff_mem_iff p d A _).2 ⟨a,ha,a',ha',heq.symm⟩
  have hm' := (mask_mem _ _).2 hm
  simp [hne, hm'] at h2

theorem covered_sound {p d : Nat} {A B : List Nat}
    (h : covered p d A B = true) {x : Nat} (hx : x < p^d) :
    ∃ a ∈ A, ∃ a' ∈ A, ∃ b ∈ B,
      addDigits p d (subDigits p d a a') b = x := by
  unfold covered at h
  have ht : (mask ((differences p d A).flatMap fun z => B.map fun b => addDigits p d z b)).testBit x = true := by
    rw [beq_iff_eq.mp h, Nat.testBit_two_pow_sub_one]
    simp [hx]
  have hh := (mask_mem _ _).1 ht
  simp only [List.mem_flatMap, List.mem_map] at hh
  rcases hh with ⟨z,hz,b,hb,he⟩
  rcases (diff_mem_iff p d A z).1 hz with ⟨a,ha,a',ha',rfl⟩
  exact ⟨a,ha,a',ha',b,hb,he⟩


-- Shared certificate definitions and soundness lemmas above adapted from Hooshmand14.lean (A14).
-- New literal witnesses found by A17, replayed by kernel reduction.
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000

theorem sharp_6 : Witness 2 5 6 [0,25,24,15,7,10] [0,3] [3,13,24,22] := by
  unfold Witness; decide
#print axioms sharp_6

theorem sharp_7 : Witness 2 5 7 [0,12,22,19,29,11,28] [0,3] [26,24,3,1] := by
  unfold Witness; decide
#print axioms sharp_7

theorem sharp_8 : Witness 2 5 8 [0,4,24,12,22,28,19,10] [16,5] [4,7,26,25] := by
  unfold Witness; decide
#print axioms sharp_8

theorem sharp_9 : Witness 2 7 9 [0,79,36,19,98,113,51,28,20] [99,34,4,61,27,82,47,38] [55,22,52,53,83,93,29] := by
  unfold Witness; decide
#print axioms sharp_9

theorem sharp_10 : Witness 2 6 10 [0,24,8,44,19,7,47,33,50,30] [0,10] [41,10,31,60] := by
  unfold Witness; decide
#print axioms sharp_10

theorem sharp_11 : Witness 2 6 11 [0,57,59,1,63,7,56,3,62,23,35] [0,9] [2,8,17,29] := by
  unfold Witness; decide
#print axioms sharp_11

theorem sharp_12 : Witness 2 6 12 [0,12,60,27,5,14,38,61,58,43,52,42] [36,39] [13,20,33,56] := by
  unfold Witness; decide
#print axioms sharp_12

theorem sharp_13 : Witness 2 6 13 [0,22,41,39,9,19,8,58,1,13,28,24,36] [0,2] [17,22,40,47] := by
  unfold Witness; decide
#print axioms sharp_13

theorem sharp_14 : Witness 2 6 14 [0,1,35,50,63,43,28,16,19,31,49,9,10,17] [63,23] [43,18,22,47] := by
  unfold Witness; decide
#print axioms sharp_14

theorem sharp_15 : Witness 2 6 15 [0,58,7,51,34,41,44,60,19,9,21,54,12,27,36] [49,15] [22,20,23,21] := by
  unfold Witness; decide
#print axioms sharp_15

theorem sharp_16 : Witness 2 6 16 [0,43,32,23,13,28,63,45,26,6,8,48,36,52,18,59] [9,26] [58,56,59,57] := by
  unfold Witness; decide
#print axioms sharp_16

theorem sharp_17 : Witness 2 7 17 [0,56,23,82,37,99,124,94,98,123,3,6,45,76,101,30,114] [0,26] [73,36,75,38] := by
  unfold Witness; decide
#print axioms sharp_17

theorem sharp_18 : Witness 2 7 18 [0,7,87,67,74,44,107,114,52,80,3,65,85,112,47,84,26,56] [0,76] [4,65,79,10] := by
  unfold Witness; decide
#print axioms sharp_18

end SharpElementaryTwo17
