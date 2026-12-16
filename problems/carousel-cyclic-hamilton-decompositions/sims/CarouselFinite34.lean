import Std

namespace CarouselFinite34

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The proper prefix residues, including the empty prefix and excluding
    the full sum. -/
def prefixes (k acc : Nat) : List Nat → List Nat
  | [] => []
  | d::ds => acc :: prefixes k ((acc+d)%k) ds

theorem prefixes_length (k acc : Nat) (ds : List Nat) :
    (prefixes k acc ds).length = ds.length := by
  induction ds generalizing acc with
  | nil => rfl
  | cons d ds ih => simp [prefixes, ih]

def distinct : List Nat → Bool
  | [] => true
  | x::xs => !xs.contains x && distinct xs

theorem distinct_correct (xs : List Nat) : distinct xs = true ↔ xs.Nodup := by
  induction xs with
  | nil => simp [distinct]
  | cons x xs ih => simp [distinct, List.nodup_cons, ih]

/-- Literal starter validity: proper prefixes, positive differences in the
half interval, exact gcd and a divisor length. -/
def Starter (n : Nat) (B : List Nat) : Prop :=
    1 < B.length ∧ n % B.length = 0 ∧ B.sum.gcd n = B.length ∧ B.Nodup ∧
    (∀ d ∈ B, 0 < d ∧ 2*d < n) ∧ (prefixes B.length 0 B).Nodup

def starterCheck (n : Nat) (B : List Nat) : Bool :=
    (1 < B.length) && (n % B.length == 0) && (B.sum.gcd n == B.length) &&
    distinct B && B.all (fun d => (0<d) && (2*d<n)) && distinct (prefixes B.length 0 B)

theorem starterCorrect (n : Nat) (B : List Nat) : starterCheck n B = true ↔ Starter n B := by
  simp [starterCheck, Starter, Bool.and_eq_true, distinct_correct, List.all_eq_true, and_assoc]

/-- The non-singleton lists are disjoint and every unused positive
half-interval difference is a unit. The unused entries are singleton starters. -/
def Partition (n : Nat) (blocks : List (List Nat)) : Prop :=
    (∀ B ∈ blocks, Starter n B) ∧ blocks.flatten.Nodup ∧
    (∀ d ∈ List.range ((n+1)/2), 0<d → d ∉ blocks.flatten → d.gcd n = 1)

def partitionCheck (n : Nat) (blocks : List (List Nat)) : Bool :=
    blocks.all (starterCheck n) && distinct blocks.flatten &&
    (List.range ((n+1)/2)).all (fun d => (d==0) || blocks.flatten.contains d || (d.gcd n==1))

theorem partitionCorrect (n : Nat) (blocks : List (List Nat)) :
    partitionCheck n blocks = true ↔ Partition n blocks := by
  simp only [partitionCheck, Partition, Bool.and_eq_true, distinct_correct, List.all_eq_true,
    starterCorrect, Bool.or_eq_true, Nat.beq_eq_true_eq, List.contains_iff_mem, and_assoc]
  constructor
  · rintro ⟨hb, hn, hd⟩
    refine ⟨hb, hn, ?_⟩
    intro d hm hp hx
    rcases hd d hm with (h | h) | h
    · omega
    · contradiction
    · exact h
  · rintro ⟨hb, hn, hd⟩
    refine ⟨hb, hn, ?_⟩
    intro d hm
    by_cases h0 : d=0
    · exact Or.inl (Or.inl h0)
    · by_cases hx : d ∈ blocks.flatten
      · exact Or.inl (Or.inr hx)
      · exact Or.inr (hd d hm (by omega) hx)

#print axioms prefixes_length
#print axioms distinct_correct
#print axioms starterCorrect
#print axioms partitionCorrect

def blocks105 : List (List Nat) :=
  [
    [35, 38, 41],
    [48, 31, 30, 49, 47, 32, 29, 50, 11, 33, 28, 51, 45, 34, 27, 52, 9, 13, 26, 18, 43, 36, 25, 19, 42, 37, 24, 20, 6, 3, 23, 21, 40, 39, 44],
    [8, 4, 12, 15, 2, 10, 5],
    [17, 14, 7, 16, 1]
  ]
theorem order105 : Partition 105 blocks105 := (partitionCorrect _ _).mp (by decide)
#print axioms order105

def blocks165 : List (List Nat) :=
  [
    [55, 58, 61],
    [78, 41, 60, 59, 42, 77, 79, 40, 6, 3, 43, 76, 80, 39, 62, 57, 44, 75, 26, 38, 63, 1, 45, 74, 82, 37, 9, 23, 46, 18, 28, 36, 65, 54, 47, 72, 29, 35, 66, 53, 48, 16, 30, 34, 12, 52, 49, 70, 31, 33, 68, 51, 50, 69, 64],
    [21, 25, 17, 7, 24, 10, 20, 15, 5, 19, 13],
    [81, 27, 4, 22, 11]
  ]
theorem order165 : Partition 165 blocks165 := (partitionCorrect _ _).mp (by decide)
#print axioms order165

def blocks195 : List (List Nat) :=
  [
    [65, 68, 71],
    [27, 49, 70, 6, 48, 93, 91, 50, 69, 72, 47, 29, 90, 51, 3, 8, 46, 95, 89, 52, 2, 74, 45, 96, 88, 53, 66, 75, 44, 97, 87, 54, 92, 11, 43, 33, 86, 55, 64, 77, 42, 34, 85, 56, 63, 78, 41, 35, 84, 57, 62, 79, 40, 36, 83, 58, 61, 80, 39, 37, 17, 59, 60, 81, 76],
    [23, 9, 24, 21, 25, 20, 10, 32, 14, 5, 15, 30, 19],
    [18, 13, 16, 12, 26]
  ]
theorem order195 : Partition 195 blocks195 := (partitionCorrect _ _).mp (by decide)
#print axioms order195

def blocks255 : List (List Nat) :=
  [
    [85, 88, 91],
    [108, 16, 115, 9, 37, 87, 44, 80, 51, 73, 58, 66, 65, 59, 72, 52, 79, 45, 1, 123, 93, 116, 100, 109, 22, 102, 114, 95, 121, 3, 43, 81, 50, 74, 57, 67, 64, 60, 71, 53, 78, 46, 23, 39, 7, 117, 99, 110, 21, 103, 113, 96, 120, 89, 42, 82, 49, 75, 56, 68, 63, 61, 70, 54, 77, 47, 84, 125, 6, 118, 13, 111, 105, 19, 27, 12, 119, 90, 126, 83, 48, 76, 55, 69, 124],
    [112, 4, 33, 15, 5, 26, 28, 20, 10, 14, 40, 25, 29, 36, 35, 30, 31],
    [18, 24, 2, 17, 34]
  ]
theorem order255 : Partition 255 blocks255 := (partitionCorrect _ _).mp (by decide)
#print axioms order255

def blocks285 : List (List Nat) :=
  [
    [95, 134, 17],
    [129, 88, 75, 142, 21, 6, 62, 60, 103, 114, 49, 73, 90, 32, 131, 86, 77, 140, 118, 99, 64, 58, 105, 112, 51, 71, 92, 125, 133, 84, 79, 138, 120, 2, 66, 56, 107, 110, 53, 69, 94, 123, 135, 82, 81, 136, 27, 34, 68, 54, 14, 108, 55, 67, 96, 121, 137, 80, 83, 39, 29, 93, 70, 52, 111, 11, 57, 65, 3, 119, 44, 78, 85, 132, 126, 91, 72, 50, 113, 9, 59, 63, 100, 117, 141, 76, 87, 130, 128, 89, 74, 48, 115, 102, 122],
    [101, 20, 30, 15, 35, 10, 40, 5, 26, 25, 12, 33, 36, 28, 41, 23, 8, 18, 45],
    [24, 38, 19, 47, 42]
  ]
theorem order285 : Partition 285 blocks285 := (partitionCorrect _ _).mp (by decide)
#print axioms order285

def blocks345 : List (List Nat) :=
  [
    [115, 124, 133],
    [156, 107, 90, 58, 24, 9, 73, 75, 7, 141, 171, 92, 105, 43, 154, 109, 88, 60, 22, 126, 71, 77, 120, 28, 54, 94, 103, 160, 152, 111, 86, 62, 135, 128, 69, 79, 3, 145, 52, 96, 101, 162, 150, 113, 84, 64, 18, 130, 67, 81, 1, 147, 165, 98, 99, 164, 33, 41, 82, 66, 16, 132, 65, 83, 114, 149, 48, 100, 97, 166, 31, 117, 80, 68, 129, 19, 63, 85, 112, 151, 161, 102, 95, 53, 144, 4, 78, 70, 12, 136, 61, 87, 110, 153, 159, 104, 93, 170, 27, 121, 76, 72, 125, 138, 59, 89, 108, 155, 157, 106, 91, 172, 140, 123, 148],
    [51, 8, 25, 34, 45, 37, 42, 40, 39, 20, 13, 5, 10, 49, 30, 6, 50, 55, 47, 35, 21, 15, 36],
    [168, 23, 56, 57, 46]
  ]
theorem order345 : Partition 345 blocks345 := (partitionCorrect _ _).mp (by decide)
#print axioms order345

def blocks435 : List (List Nat) :=
  [
    [145, 148, 151],
    [183, 31, 190, 169, 197, 162, 204, 155, 66, 3, 73, 141, 80, 134, 87, 127, 94, 120, 101, 113, 108, 106, 115, 99, 122, 92, 129, 85, 136, 78, 143, 216, 150, 64, 157, 202, 19, 195, 171, 43, 33, 36, 185, 174, 192, 167, 199, 160, 61, 153, 213, 1, 75, 139, 82, 132, 89, 125, 96, 118, 103, 111, 110, 104, 117, 97, 124, 90, 131, 83, 138, 76, 38, 69, 7, 207, 159, 200, 21, 193, 173, 186, 180, 34, 187, 27, 49, 165, 201, 13, 63, 6, 215, 144, 77, 137, 84, 130, 91, 123, 98, 116, 105, 109, 112, 102, 119, 95, 126, 88, 133, 81, 140, 74, 147, 212, 9, 205, 16, 198, 168, 46, 175, 39, 182, 177, 44, 170, 51, 163, 203, 156, 210, 4, 72, 142, 79, 135, 86, 128, 93, 121, 100, 114, 214],
    [189, 42, 17, 40, 48, 67, 50, 65, 52, 5, 25, 32, 56, 30, 15, 28, 60, 55, 62, 24, 35, 22, 37, 20, 10, 18, 70, 45, 57],
    [54, 58, 29, 12, 47]
  ]
theorem order435 : Partition 435 blocks435 := (partitionCorrect _ _).mp (by decide)
#print axioms order435

def blocks465 : List (List Nat) :=
  [
    [155, 158, 161],
    [39, 193, 195, 192, 41, 36, 42, 190, 198, 189, 44, 188, 200, 32, 201, 186, 202, 185, 203, 29, 204, 183, 205, 27, 51, 26, 207, 180, 208, 179, 54, 178, 210, 177, 56, 176, 212, 175, 213, 174, 214, 173, 215, 17, 216, 171, 217, 170, 63, 14, 219, 168, 220, 12, 66, 11, 222, 165, 68, 9, 69, 163, 225, 162, 71, 6, 72, 160, 228, 159, 74, 3, 230, 2, 231, 156, 77, 194, 78, 154, 79, 153, 80, 152, 81, 151, 82, 150, 83, 149, 84, 148, 85, 147, 86, 146, 87, 145, 88, 144, 89, 143, 90, 142, 91, 141, 92, 140, 93, 139, 94, 138, 95, 137, 96, 136, 97, 135, 98, 134, 99, 133, 100, 132, 101, 131, 102, 130, 103, 129, 104, 128, 105, 127, 106, 126, 107, 125, 108, 124, 109, 123, 110, 122, 111, 121, 112, 120, 113, 119, 114, 118, 115, 117, 232],
    [19, 5, 33, 22, 47, 70, 30, 25, 75, 73, 58, 59, 10, 45, 24, 50, 38, 48, 21, 65, 35, 20, 18, 37, 1, 23, 15, 40, 60, 57, 55],
    [53, 46, 62, 31, 8]
  ]
theorem order465 : Partition 465 blocks465 := (partitionCorrect _ _).mp (by decide)
#print axioms order465

def blocks555 : List (List Nat) :=
  [
    [185, 188, 191],
    [48, 226, 240, 219, 62, 27, 69, 205, 261, 198, 268, 6, 275, 184, 97, 177, 104, 170, 111, 163, 118, 156, 125, 149, 132, 142, 139, 135, 146, 128, 153, 121, 160, 114, 167, 107, 174, 100, 181, 93, 3, 86, 195, 264, 202, 72, 24, 250, 216, 243, 38, 51, 230, 229, 237, 222, 244, 215, 251, 23, 258, 201, 265, 9, 87, 2, 94, 180, 101, 173, 108, 166, 115, 159, 122, 152, 129, 145, 136, 138, 143, 131, 150, 124, 157, 117, 164, 110, 171, 103, 178, 96, 233, 89, 192, 267, 14, 260, 21, 253, 213, 246, 220, 54, 42, 47, 234, 225, 241, 33, 63, 211, 255, 204, 77, 12, 84, 190, 276, 183, 98, 176, 105, 169, 112, 162, 119, 155, 126, 148, 133, 141, 140, 134, 147, 127, 154, 120, 161, 113, 168, 106, 175, 99, 182, 92, 189, 270, 11, 78, 18, 71, 210, 249, 217, 57, 224, 235, 231, 228, 53, 221, 245, 29, 252, 207, 259, 200, 81, 193, 273, 186, 95, 179, 102, 172, 109, 165, 116, 158, 123, 151, 130, 144, 274],
    [218, 49, 17, 65, 75, 44, 59, 60, 80, 39, 64, 55, 85, 34, 32, 50, 90, 66, 70, 8, 58, 61, 5, 40, 26, 56, 10, 35, 68, 88, 15, 30, 36, 83, 20, 25, 45],
    [236, 41, 22, 74, 37]
  ]
theorem order555 : Partition 555 blocks555 := (partitionCorrect _ _).mp (by decide)
#print axioms order555

end CarouselFinite34
