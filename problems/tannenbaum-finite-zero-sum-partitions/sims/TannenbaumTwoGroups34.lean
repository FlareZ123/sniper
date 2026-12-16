import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace Tannenbaum34

def size (ms : List Nat) : Nat := ms.foldl (· * ·) 1

def coordSum (ms : List Nat) (xs : List Nat) : Bool :=
  match ms with
  | [] => true
  | m::rest => ((xs.map (fun x => (x / size rest) % m)).sum % m == 0) && coordSum rest (xs.map (fun x => x % size rest))

def valid (ms : List Nat) (t : Nat) (blocks : List (List Nat)) : Bool :=
  let n := size ms
  let e := size (ms.map (fun _ => 2))
  let ys := blocks.flatten
  ys.length == n-1 && (List.range (n-1)).all (fun i => (ys.filter (fun x => x == i+1)).length == 1) &&
  blocks.all (fun xs => (xs.length == 2 || xs.length == 3) && coordSum ms xs) &&
  2 * ((blocks.filter (fun xs => xs.length == 2)).length + t) == n-e

-- All admissible pure profiles are obtained after adding independent good
-- six-sets. This is the exact numerical induction for any index-four lift.
theorem extend_profile (t f b : Nat) (hlo : b ≤ f) (ht : b ≤ t)
    (hmax : t ≤ f+3*b) (hres : t%3=b%3) :
    ∃ c j : Nat, b ≤ c ∧ c ≤ f ∧ c%3=b%3 ∧ j ≤ b ∧ t=c+3*j := by
  let u := (t-b)/3
  let v := (f-b)/3
  let w := min u v
  have htu : t=b+3*u := by dsimp [u]; omega
  have hw : w ≤ v ∧ w ≤ u := ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
  have huv : u ≤ v+b := by dsimp [u,v]; omega
  refine ⟨b+3*w,u-w,by omega,?_,by omega,?_,by omega⟩
  · dsimp [v] at hw; omega
  · dsimp [w]; omega

-- Given n allowable switch cycles, every requested step is attainable.
theorem switch_profile (b f a t : Nat) (hbf : b ≤ f) (ht : b ≤ t)
    (hmax : t ≤ f+3*a) (hres : t%3=b%3) :
    ∃ c j : Nat, b ≤ c ∧ c ≤ f ∧ c%3=b%3 ∧ j ≤ a ∧ t=c+3*j := by
  let u := (t-b)/3
  let v := (f-b)/3
  let w := min u v
  have htu : t=b+3*u := by dsimp [u]; omega
  have hw : w ≤ v ∧ w ≤ u := ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
  have huv : u ≤ v+a := by dsimp [u,v]; omega
  refine ⟨b+3*w,u-w,by omega,?_,by omega,?_,by omega⟩
  · dsimp [v] at hw; omega
  · dsimp [w]; omega

-- The parity rule of the 3-row trade: on a cyclic arrangement the two
-- row-choices at each node are opposite, and each required central bit
-- is the XOR of successive outgoing row bits.
theorem three_cycle_bits (a b c : Bool) (h : (a ^^ b) ^^ c = false) :
    ∃ x y z : Bool, x ^^ y = a ∧ y ^^ z = b ∧ z ^^ x = c := by
  cases a <;> cases b <;> cases c <;> simp_all <;> decide

-- Two partitions of a triple of quotient rows: A uses bits l,l,0;
-- B translates the second index by u with l(i+u)=!l(i).
theorem complementary_parity (l : Bool) :
    (l ^^ l) ^^ false = false ∧
    ((!l) ^^ (!(!l))) ^^ true = false := by
  cases l <;> decide

theorem base_4_2_2_4 : valid [4, 2, 2] 4 [[1, 8, 9], [2, 4, 14], [3, 6, 13], [5, 7, 10], [11, 12, 15]] = true := by decide
theorem base_4_2_2_2_0 : valid [4, 2, 2, 2] 0 [[2, 16, 18], [1, 4, 5], [3, 20, 23], [8, 24], [14, 30], [7, 17, 22], [11, 27], [13, 29], [9, 25], [6, 19, 21], [10, 26], [12, 28], [15, 31]] = true := by decide
theorem base_4_2_2_2_3 : valid [4, 2, 2, 2] 3 [[2, 16, 18], [1, 4, 5], [3, 20, 23], [8, 24], [14, 30], [7, 17, 22], [11, 27], [13, 29], [9, 25], [10, 15, 21], [6, 12, 26], [19, 28, 31]] = true := by decide
theorem base_4_2_2_2_6 : valid [4, 2, 2, 2] 6 [[2, 16, 18], [1, 4, 5], [3, 20, 23], [8, 24], [14, 30], [9, 10, 19], [6, 15, 25], [21, 26, 31], [7, 11, 28], [12, 13, 17], [22, 27, 29]] = true := by decide
theorem base_8_2_2_4 : valid [8, 2, 2] 4 [[8, 24], [1, 16, 17], [2, 4, 30], [3, 15, 20], [5, 29], [10, 26], [14, 22], [19, 23, 28], [6, 12, 18], [7, 31], [9, 25], [11, 27], [13, 21]] = true := by decide
theorem base_8_2_2_7 : valid [8, 2, 2] 7 [[8, 24], [1, 16, 17], [2, 4, 30], [3, 15, 20], [5, 29], [10, 26], [14, 22], [19, 23, 28], [6, 7, 25], [9, 11, 18], [12, 27, 31], [13, 21]] = true := by decide
theorem base_8_2_2_10 : valid [8, 2, 2] 10 [[8, 24], [1, 16, 17], [2, 4, 30], [3, 15, 20], [5, 29], [10, 12, 14], [21, 22, 27], [7, 13, 18], [6, 9, 23], [11, 28, 31], [19, 25, 26]] = true := by decide
theorem base_4_4_2_4 : valid [4, 4, 2] 4 [[1, 4, 5], [3, 16, 23], [2, 18, 20], [8, 24], [10, 30], [13, 29], [15, 27], [6, 17, 19], [11, 31], [7, 21, 22], [9, 25], [12, 28], [14, 26]] = true := by decide
theorem base_4_4_2_7 : valid [4, 4, 2] 7 [[1, 4, 5], [3, 16, 23], [8, 12, 20], [9, 25], [2, 6], [10, 30], [13, 29], [19, 24, 31], [11, 14, 17], [7, 21, 22], [15, 27], [18, 26, 28]] = true := by decide
theorem base_4_4_2_10 : valid [4, 4, 2] 10 [[1, 4, 5], [3, 16, 23], [8, 12, 20], [9, 25], [2, 6], [10, 15, 17], [7, 14, 29], [11, 13, 18], [19, 24, 31], [21, 26, 27], [22, 28, 30]] = true := by decide
theorem base_4_4_4_4 : valid [4, 4, 4] 4 [[2, 32, 34], [8, 24, 48], [10, 18, 56], [40, 50, 58], [21, 63], [1, 3], [4, 12], [23, 61], [38, 46], [41, 43], [28, 52], [30, 54], [5, 15], [17, 51], [25, 59], [31, 53], [37, 47], [6, 14], [7, 13], [16, 26, 42], [9, 11], [19, 49], [20, 60], [22, 62], [27, 57], [29, 55], [33, 35], [36, 44], [39, 45]] = true := by decide
theorem base_4_4_4_7 : valid [4, 4, 4] 7 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 63], [4, 12], [7, 13], [27, 57], [30, 54], [17, 25, 42], [5, 15], [6, 14], [20, 60], [33, 56, 59], [1, 16, 51], [9, 11], [18, 50], [19, 49], [22, 62], [23, 61], [26, 58], [28, 52], [29, 55], [31, 53], [36, 44], [37, 47], [38, 46], [39, 45]] = true := by decide
theorem base_4_4_4_10 : valid [4, 4, 4] 10 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 63], [4, 12], [7, 13], [27, 57], [30, 54], [5, 37, 42], [16, 23, 45], [19, 49], [1, 39, 44], [47, 56, 61], [28, 52], [6, 14], [18, 50], [25, 59], [15, 33, 36], [9, 11], [17, 51], [20, 60], [22, 62], [26, 58], [29, 55], [31, 53], [38, 46]] = true := by decide
theorem base_4_4_4_13 : valid [4, 4, 4] 13 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 63], [4, 12], [7, 13], [27, 57], [30, 54], [5, 37, 42], [16, 23, 45], [19, 49], [1, 22, 61], [29, 55], [15, 25, 60], [9, 11], [36, 44], [17, 20, 47], [33, 56, 59], [31, 53], [39, 51, 62], [6, 14], [18, 50], [26, 58], [28, 52], [38, 46]] = true := by decide
theorem base_4_4_4_16 : valid [4, 4, 4] 16 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 63], [4, 12], [7, 13], [27, 57], [30, 54], [5, 37, 42], [16, 23, 45], [19, 49], [1, 22, 61], [29, 55], [15, 25, 60], [9, 11], [36, 44], [17, 20, 47], [33, 56, 59], [31, 53], [39, 51, 62], [6, 14], [18, 50], [26, 28, 46], [38, 52, 58]] = true := by decide
theorem base_4_4_4_19 : valid [4, 4, 4] 19 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 63], [4, 12], [7, 13], [27, 57], [30, 54], [5, 37, 42], [16, 23, 45], [19, 49], [1, 22, 61], [29, 55], [15, 25, 60], [9, 11], [36, 44], [6, 31, 51], [26, 28, 46], [38, 52, 58], [17, 18, 33], [14, 20, 50], [39, 53, 56], [47, 59, 62]] = true := by decide
theorem base_4_4_4_22 : valid [4, 4, 4] 22 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 63], [4, 12], [7, 13], [27, 57], [30, 54], [5, 37, 42], [16, 23, 45], [19, 49], [25, 29, 46], [1, 22, 61], [6, 28, 50], [11, 26, 51], [38, 52, 58], [14, 31, 59], [33, 53, 62], [15, 18, 55], [17, 20, 47], [9, 36, 39], [44, 56, 60]] = true := by decide
theorem base_4_4_4_25 : valid [4, 4, 4] 25 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 63], [4, 12], [7, 13], [27, 29, 44], [18, 30, 36], [14, 31, 59], [16, 23, 45], [1, 22, 61], [5, 6, 9], [19, 28, 37], [25, 26, 33], [15, 20, 49], [11, 17, 56], [38, 53, 57], [39, 55, 58], [46, 50, 52], [42, 60, 62], [47, 51, 54]] = true := by decide
theorem base_4_4_4_28 : valid [4, 4, 4] 28 [[2, 32, 34], [8, 24, 48], [10, 35, 43], [3, 40, 41], [21, 30, 33], [4, 23, 57], [5, 37, 42], [7, 18, 63], [12, 22, 50], [27, 29, 44], [15, 25, 60], [38, 49, 61], [9, 45, 46], [13, 19, 52], [11, 26, 51], [39, 53, 56], [1, 28, 55], [6, 16, 62], [14, 31, 59], [17, 20, 47], [36, 54, 58]] = true := by decide

end Tannenbaum34

#print axioms Tannenbaum34.extend_profile
#print axioms Tannenbaum34.switch_profile
#print axioms Tannenbaum34.three_cycle_bits
#print axioms Tannenbaum34.complementary_parity
#print axioms Tannenbaum34.base_4_2_2_4
#print axioms Tannenbaum34.base_4_2_2_2_0
#print axioms Tannenbaum34.base_4_2_2_2_3
#print axioms Tannenbaum34.base_4_2_2_2_6
#print axioms Tannenbaum34.base_8_2_2_4
#print axioms Tannenbaum34.base_8_2_2_7
#print axioms Tannenbaum34.base_8_2_2_10
#print axioms Tannenbaum34.base_4_4_2_4
#print axioms Tannenbaum34.base_4_4_2_7
#print axioms Tannenbaum34.base_4_4_2_10
#print axioms Tannenbaum34.base_4_4_4_4
#print axioms Tannenbaum34.base_4_4_4_7
#print axioms Tannenbaum34.base_4_4_4_10
#print axioms Tannenbaum34.base_4_4_4_13
#print axioms Tannenbaum34.base_4_4_4_16
#print axioms Tannenbaum34.base_4_4_4_19
#print axioms Tannenbaum34.base_4_4_4_22
#print axioms Tannenbaum34.base_4_4_4_25
#print axioms Tannenbaum34.base_4_4_4_28
