import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace Skolem59

/-- Mixed-radix encoding: leftmost coordinate is most significant. -/
def cardinal (ms : List Nat) : Nat := ms.prod

def decode : List Nat → Nat → List Nat
  | [], _ => []
  | m :: ms, x => (x / cardinal ms % m) :: decode ms x

def encode : List Nat → List Nat → Nat
  | m :: ms, a :: as => a % m * cardinal ms + encode ms as
  | _, _ => 0

def inverse (ms : List Nat) (x : Nat) : Nat :=
  encode ms ((ms.zip (decode ms x)).map fun (m,a) => (m - a) % m)

def coordSum (ms : List Nat) (t : List Nat) : Bool :=
  (ms.zipIdx).all fun (m,j) => (t.map fun x => (decode ms x)[j]!).sum % m == 0

def ordThree (ms : List Nat) (x : Nat) : Bool :=
  x != inverse ms x && coordSum ms [x,x,x]

def labels (ms : List Nat) (ts : List (List Nat)) (ls : List Nat) : List Nat :=
  ((ts.flatten ++ ls).flatMap fun x => [x, inverse ms x])

def check (ms : List Nat) (ts : List (List Nat)) (ls : List Nat) : Bool :=
  ms.all (fun m => m > 0) &&
  ts.all (fun t => t.length == 3 && t.all (fun x => x < cardinal ms) && coordSum ms t) &&
  ls.all (fun x => x < cardinal ms && ordThree ms x) &&
  ((List.range (cardinal ms)).filter fun x => x != inverse ms x).length / 2 % 3 == ls.length &&
  ((List.range (cardinal ms)).all fun x => (labels ms ts ls).count x == if x == inverse ms x then 0 else 1)

/-- Literal finite formulation of the source condition, strengthened by requiring
    every residual inverse pair to have order three. No witness-search procedure
    is assumed complete: the supplied labels themselves prove existence. -/
def Partition (ms : List Nat) (ts : List (List Nat)) (ls : List Nat) : Prop :=
  (∀ m ∈ ms, 0 < m) ∧
  (∀ t ∈ ts, t.length = 3 ∧ (∀ x ∈ t, x < cardinal ms) ∧ coordSum ms t = true) ∧
  (∀ x ∈ ls, x < cardinal ms ∧ ordThree ms x = true) ∧
  ((List.range (cardinal ms)).filter fun x => x != inverse ms x).length / 2 % 3 = ls.length ∧
  (∀ x, x < cardinal ms → (labels ms ts ls).count x = if x = inverse ms x then 0 else 1)

theorem check_sound (ms : List Nat) (ts : List (List Nat)) (ls : List Nat)
    (h : check ms ts ls = true) : Partition ms ts ls := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨hm, ht⟩, hl⟩, hq⟩, hc⟩ := h
  refine ⟨hm, ?_, ?_, hq, ?_⟩
  · intro t ht'
    have ht'' := ht t ht'
    exact ⟨ht''.1.1, ht''.1.2, ht''.2⟩
  · intro x hx
    exact hl x hx
  · intro x hx
    exact hc x (List.mem_range.mpr hx)

/-- The arithmetic obstruction in the rank-one C4 lift is local:
    the two triples have equal sums mod 4, and swapping the opposite
    pair corrects the sole nonzero common even sum. -/
theorem vertexOrientation (a b c : Nat)
    (h : (a + (a+1) + b + (b+1) + c + (c+2)) % 4 = 0) :
    ((a+b+c)%4=0 ∧ ((a+1)+(b+1)+(c+2))%4=0) ∨
    ((a+b+(c+2))%4=0 ∧ ((a+1)+(b+1)+c)%4=0) := by omega

/-- Exact source arithmetic: each good six consumes three inverse pairs;
    any collection of these plus q pairs has the maximal allowed count. -/
theorem sourceCount (f k q : Nat) (hf : f=3*k+q) (hq:q<3) :
    k=f/3 ∧ q=f%3 := by omega

/-- When all leftover inverse classes have zero image in a quotient C2,
    every zero-sum triple image must have even total parity. -/
theorem parityObstruction (triples : List (List Nat)) (leaves : List Nat)
    (ht : ∀ t ∈ triples, t.sum % 2 = 0)
    (hl : ∀ x ∈ leaves, x % 2 = 0) :
    (triples.flatten ++ leaves).sum % 2 = 0 := by
  have haux : ∀ xs : List Nat, (∀ x ∈ xs, x%2=0) → xs.sum%2=0 := by
    intro xs; induction xs with
    | nil => simp
    | cons x xs ih =>
      intro h
      have hx := h x (by simp)
      have hr := ih (by intro y hy; exact h y (by simp [hy]))
      simp only [List.sum_cons]
      omega
  have hsum : triples.flatten.sum % 2 = 0 := by
    induction triples with
    | nil => simp
    | cons t ts ih =>
      have h1 := ht t (by simp)
      have h2 := ih (by intro u hu; exact ht u (by simp [hu]))
      simp only [List.flatten_cons, List.sum_append]
      omega
  have hleaf := haux leaves hl
  simp only [List.sum_append]
  omega

def base1_moduli : List Nat := [2, 2, 3]
def base1_triples : List (List Nat) := [[4, 7, 10]]
def base1_leaves : List Nat := [1]
theorem base1 : Partition base1_moduli base1_triples base1_leaves :=
  check_sound _ _ _ (by decide)

def base2_moduli : List Nat := [2, 2, 9]
def base2_triples : List (List Nat) := [[1, 30, 32], [2, 11, 14], [12, 25, 35], [4, 19, 22], [10, 24, 29]]
def base2_leaves : List Nat := [3]
theorem base2 : Partition base2_moduli base2_triples base2_leaves :=
  check_sound _ _ _ (by decide)

def base3_moduli : List Nat := [8, 4, 3]
def base3_triples : List (List Nat) := [[29, 30, 52], [7, 69, 47], [33, 42, 45], [5, 38, 71], [18, 28, 65], [12, 13, 74], [3, 16, 92], [23, 41, 50], [4, 51, 56], [14, 21, 76], [15, 17, 79], [24, 43, 44], [31, 34, 58], [20, 22, 81], [26, 36, 37]]
def base3_leaves : List Nat := [1]
theorem base3 : Partition base3_moduli base3_triples base3_leaves :=
  check_sound _ _ _ (by decide)

def base4_moduli : List Nat := [8, 4, 9]
def base4_triples : List (List Nat) := [[11, 155, 167], [60, 136, 173], [57, 115, 170], [37, 48, 248], [55, 127, 151], [74, 102, 157], [66, 117, 150], [19, 246, 104], [103, 128, 138], [39, 73, 185], [4, 33, 17], [68, 71, 239], [70, 143, 165], [9, 110, 214], [36, 72, 180], [15, 93, 225], [107, 131, 140], [81, 120, 132], [16, 83, 234], [67, 79, 196], [1, 279, 53], [62, 92, 188], [61, 123, 158], [22, 208, 139], [51, 69, 222], [47, 105, 181], [43, 80, 183], [88, 113, 141], [21, 283, 65], [38, 106, 189], [77, 126, 130], [44, 134, 164], [76, 86, 171], [13, 96, 233], [56, 64, 249], [59, 101, 209], [82, 118, 133], [41, 54, 238], [46, 52, 235], [10, 111, 212], [78, 122, 142], [14, 149, 179], [63, 129, 177], [20, 255, 58], [2, 159, 172], [40, 49, 244], [91, 97, 145]]
def base4_leaves : List Nat := [3]
theorem base4 : Partition base4_moduli base4_triples base4_leaves :=
  check_sound _ _ _ (by decide)

def base5_moduli : List Nat := [4, 2, 2, 2, 3]
def base5_triples : List (List Nat) := [[13, 72, 38], [34, 39, 68], [36, 41, 52], [33, 35, 49], [4, 7, 10], [22, 75, 44], [29, 42, 70], [25, 31, 55], [19, 73, 43], [28, 40, 61], [37, 45, 59], [16, 79, 46], [30, 47, 64]]
def base5_leaves : List Nat := [1]
theorem base5 : Partition base5_moduli base5_triples base5_leaves :=
  check_sound _ _ _ (by decide)

def base6_moduli : List Nat := [4, 2, 2, 2, 9]
def base6_triples : List (List Nat) := [[39, 178, 215], [37, 83, 267], [30, 41, 64], [103, 108, 212], [129, 138, 156], [10, 270, 143], [91, 105, 155], [73, 128, 204], [12, 98, 250], [48, 158, 181], [90, 133, 182], [19, 221, 93], [13, 127, 283], [31, 259, 142], [118, 141, 164], [47, 227, 113], [74, 102, 175], [72, 100, 179], [49, 165, 209], [89, 122, 185], [55, 107, 261], [21, 217, 95], [58, 241, 115], [11, 75, 229], [57, 77, 271], [28, 264, 131], [82, 85, 148], [22, 84, 245], [65, 219, 139], [87, 137, 199], [66, 147, 210], [46, 81, 260], [124, 136, 163], [67, 166, 190], [1, 145, 151], [38, 154, 195], [97, 114, 203], [79, 116, 183], [4, 243, 104], [2, 191, 194], [56, 237, 112], [20, 268, 135], [94, 111, 200], [29, 121, 273], [125, 130, 177]]
def base6_leaves : List Nat := [3]
theorem base6 : Partition base6_moduli base6_triples base6_leaves :=
  check_sound _ _ _ (by decide)

def base7_moduli : List Nat := [2, 2, 2, 3, 3]
def base7_triples : List (List Nat) := [[4, 38, 42], [14, 20, 35], [22, 52, 64], [13, 21, 32], [10, 58, 70], [23, 44, 56], [12, 57, 66], [28, 43, 67], [30, 49, 59], [5, 46, 51]]
def base7_leaves : List Nat := [3, 1]
theorem base7 : Partition base7_moduli base7_triples base7_leaves :=
  check_sound _ _ _ (by decide)

def base8_moduli : List Nat := [4, 2, 2, 3, 3]
def base8_triples : List (List Nat) := [[28, 50, 132], [31, 84, 95], [32, 37, 141], [54, 59, 79], [23, 122, 68], [14, 93, 103], [62, 65, 86], [12, 42, 117], [51, 55, 104], [5, 108, 43], [70, 71, 78], [19, 53, 138], [4, 127, 61], [40, 60, 92], [21, 89, 100], [38, 47, 83], [13, 134, 63], [10, 26, 30], [46, 48, 80], [39, 44, 73], [49, 67, 94], [41, 64, 105]]
def base8_leaves : List Nat := [3, 1]
theorem base8 : Partition base8_moduli base8_triples base8_leaves :=
  check_sound _ _ _ (by decide)

end Skolem59
#print axioms Skolem59.check_sound
#print axioms Skolem59.vertexOrientation
#print axioms Skolem59.sourceCount
#print axioms Skolem59.parityObstruction
#print axioms Skolem59.base1
#print axioms Skolem59.base2
#print axioms Skolem59.base3
#print axioms Skolem59.base4
#print axioms Skolem59.base5
#print axioms Skolem59.base6
#print axioms Skolem59.base7
#print axioms Skolem59.base8
