import Std

namespace Hooshmand14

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

-- Large-prime cyclic-gap arithmetic.  q-1 centers can also fit when q>=4.
theorem cyclic_gap (k q r : Nat) (hk : k >= 2) (hq : q >= 4) (hr : r < k) :
    k * q + r <= (2*k-1)*(q-1) := by
  have h₁ : 0 <= (k-2)*(q-4) := Nat.zero_le _
  -- Multiplicative inequality follows after expressing both factors as successors.
  have h₂ : k * q + (k-1) <= (2*k-1)*(q-1) := by
    obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le hk
    obtain ⟨v, rfl⟩ := Nat.exists_eq_add_of_le hq
    have a : 2 * (2+u) - 1 = 3+2*u := by omega
    have b : 4+v-1 = 3+v := by omega
    have c : 2+u-1 = 1+u := by omega
    rw [a,b,c]
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
    omega
  exact Nat.le_trans (Nat.add_le_add_left (by omega) _) h₂


set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000

theorem w2_6 : Witness 2 5 6 [0, 2, 11, 12, 19, 30] [12, 13, 26, 27] [5, 13] := by
  unfold Witness; decide

theorem w2_7 : Witness 2 5 7 [0, 4, 12, 13, 19, 20, 23] [13, 28] [4, 10, 22, 24] := by
  unfold Witness; decide

theorem w2_8 : Witness 2 5 8 [0, 3, 4, 7, 8, 14, 15, 17] [5, 18] [8, 10, 16, 18] := by
  unfold Witness; decide

theorem w2_9 : Witness 2 7 9 [0, 1, 12, 19, 32, 33, 65, 86, 103] [38, 61, 84, 87, 98, 105, 108] [4, 21, 26, 29, 35, 42, 50, 78] := by
  unfold Witness; decide

theorem w2_10 : Witness 2 6 10 [0, 4, 5, 9, 11, 23, 29, 47, 51, 56] [15, 26, 46, 59] [24, 53] := by
  unfold Witness; decide

theorem w3_4 : Witness 3 3 4 [0, 6, 14, 23] [12, 22, 23, 24] [20, 21, 25] := by
  unfold Witness; decide

theorem w3_5 : Witness 3 4 5 [0, 20, 24, 68, 71] [1, 6, 15, 19, 24, 35, 47, 61, 73] [3, 14, 20, 29, 38, 59, 67] := by
  unfold Witness; decide

theorem w3_6 : Witness 3 4 6 [0, 18, 38, 43, 50, 66] [16, 22, 34, 58, 64, 71, 79] [11, 32, 37, 38, 45, 71] := by
  unfold Witness; decide

theorem w3_7 : Witness 3 4 7 [0, 19, 27, 34, 36, 42, 54] [3, 7, 20, 44, 72] [0, 31, 44, 55, 68, 78] := by
  unfold Witness; decide

theorem w3_8 : Witness 3 4 8 [0, 4, 5, 21, 54, 58, 65, 76] [5, 20, 38, 44, 68] [16, 50, 58, 72] := by
  unfold Witness; decide

theorem w3_9 : Witness 3 4 9 [0, 22, 23, 29, 50, 53, 60, 73, 76] [32, 42, 74, 78] [49, 61, 71] := by
  unfold Witness; decide

theorem w5_3 : Witness 5 2 3 [0, 16, 20] [4, 5, 6, 16, 17, 23] [2, 3, 4, 10, 14, 16, 17] := by
  unfold Witness; decide

theorem w5_4 : Witness 5 2 4 [0, 7, 17, 23] [3, 6, 10, 14] [20, 21, 22, 23, 24] := by
  unfold Witness; decide

theorem w5_5 : Witness 5 2 5 [0, 6, 12, 18, 19] [4, 9, 14, 19, 24] [1, 6, 22] := by
  unfold Witness; decide

theorem w5_6 : Witness 5 2 6 [0, 5, 6, 13, 14, 22] [11, 21, 23] [1, 15] := by
  unfold Witness; decide

theorem w5_7 : Witness 5 3 7 [0, 16, 25, 36, 72, 87, 119] [28, 32, 35, 45, 75, 77, 98, 105, 108, 112] [0, 6, 13, 18, 44, 48, 52, 78, 85] := by
  unfold Witness; decide

theorem w5_8 : Witness 5 3 8 [0, 8, 12, 57, 61, 64, 66, 118] [15, 45, 52, 58, 75, 85, 102] [19, 20, 28, 39, 62, 63, 79, 102] := by
  unfold Witness; decide

theorem w5_9 : Witness 5 3 9 [0, 21, 29, 55, 62, 75, 85, 89, 99] [16, 21, 54, 88, 106] [3, 30, 65, 70, 113, 118] := by
  unfold Witness; decide

theorem w5_10 : Witness 5 3 10 [0, 33, 40, 64, 69, 94, 107, 111, 112, 124] [19, 27, 56, 77, 112] [33, 36, 62, 65, 68, 78] := by
  unfold Witness; decide

theorem w7_3 : Witness 7 2 3 [0, 26, 47] [3, 4, 10, 15, 17, 20, 28, 30, 35, 42, 46] [4, 14, 16, 17, 18, 19, 24, 28, 29, 30, 31, 41] := by
  unfold Witness; decide

theorem w7_4 : Witness 7 2 4 [0, 5, 28, 34] [7, 20, 23, 27, 30, 38] [4, 7, 14, 22, 30, 38, 45] := by
  unfold Witness; decide

theorem w7_5 : Witness 7 2 5 [0, 6, 37, 42, 44] [6, 9, 25, 40] [9, 12, 25, 28, 45, 48] := by
  unfold Witness; decide

theorem w7_6 : Witness 7 2 6 [0, 3, 16, 28, 33, 37] [37, 38, 43, 44] [6, 37, 45] := by
  unfold Witness; decide

theorem w7_7 : Witness 7 2 7 [0, 1, 28, 31, 36, 39, 42] [39, 41] [1, 10, 25, 34] := by
  unfold Witness; decide

theorem w7_8 : Witness 7 2 8 [0, 15, 18, 20, 21, 36, 38, 42] [25, 26] [0, 12, 24] := by
  unfold Witness; decide

theorem w7_9 : Witness 7 2 9 [0, 3, 4, 11, 17, 21, 25, 36, 40] [20, 23, 25] [26, 28] := by
  unfold Witness; decide

theorem w7_10 : Witness 7 2 10 [0, 1, 4, 15, 16, 19, 26, 28, 30, 42] [7, 19, 24] [2, 34] := by
  unfold Witness; decide

theorem w7_11 : Witness 7 2 11 [0, 3, 4, 14, 17, 18, 19, 20, 29, 30, 41] [2, 27, 33] [7, 16] := by
  unfold Witness; decide

theorem w7_12 : Witness 7 2 12 [0, 4, 6, 10, 11, 20, 30, 40, 41, 43, 44, 46] [12, 20, 37] [8, 46] := by
  unfold Witness; decide

theorem w7_13 : Witness 7 2 13 [0, 1, 2, 3, 8, 9, 10, 16, 17, 18, 24, 43, 44] [1, 12] [2, 14, 33] := by
  unfold Witness; decide

theorem w7_14 : Witness 7 3 14 [0, 35, 64, 99, 102, 113, 246, 263, 268, 276, 278, 284, 331, 338] [74, 94, 111, 239, 325, 337] [124, 151, 203, 209, 286, 332, 336] := by
  unfold Witness; decide

theorem w11_3 : Witness 11 2 3 [0, 99, 107] [4, 5, 20, 23, 28, 32, 35, 39, 41, 44, 49, 51, 58, 59, 65, 67, 68, 77, 86, 94, 95, 105, 106, 107, 112, 113, 114, 118] [0, 1, 5, 17, 24, 28, 29, 35, 36, 40, 41, 48, 52, 59, 64, 67, 69, 76, 77, 79, 93, 105, 106, 110, 114, 119, 120] := by
  unfold Witness; decide

theorem difference19 : mask (differences 19 1 [0,1,2,6,9]) = 2^19-1 := by decide


#print axioms independent_sound
#print axioms covered_sound
#print axioms cyclic_gap
#print axioms w2_6
#print axioms w2_7
#print axioms w2_8
#print axioms w2_9
#print axioms w2_10
#print axioms w3_4
#print axioms w3_5
#print axioms w3_6
#print axioms w3_7
#print axioms w3_8
#print axioms w3_9
#print axioms w5_3
#print axioms w5_4
#print axioms w5_5
#print axioms w5_6
#print axioms w5_7
#print axioms w5_8
#print axioms w5_9
#print axioms w5_10
#print axioms w7_3
#print axioms w7_4
#print axioms w7_5
#print axioms w7_6
#print axioms w7_7
#print axioms w7_8
#print axioms w7_9
#print axioms w7_10
#print axioms w7_11
#print axioms w7_12
#print axioms w7_13
#print axioms w7_14
#print axioms w11_3
#print axioms difference19
end Hooshmand14
