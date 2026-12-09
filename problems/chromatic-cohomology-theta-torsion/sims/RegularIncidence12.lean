import Std

/-! Exact integral saturation certificates for the five small branched regular
    incidence-twelve boundary matrices. No Mathlib or native_decide. -/
namespace RegularIncidence12

abbrev Mat (m n : Nat) := Fin m → Fin n → Int
abbrev Vec (n : Nat) := Fin n → Int

def sumF : {n : Nat} → (Fin n → Int) → Int
  | 0, _ => 0
  | _+1, f => f 0 + sumF (fun i => f i.succ)

theorem sumF_add {n} (f g : Vec n) :
    sumF (fun i => f i + g i) = sumF f + sumF g := by
  induction n with
  | zero => simp [sumF]
  | succ n ih =>
    simp only [sumF, ih]
    omega

theorem sumF_left {n} (a : Int) (f : Vec n) :
    sumF (fun i => a * f i) = a * sumF f := by
  induction n with
  | zero => simp [sumF]
  | succ n ih => simp only [sumF, ih, Int.mul_add]

theorem sumF_right {n} (a : Int) (f : Vec n) :
    sumF (fun i => f i * a) = sumF f * a := by
  simp only [Int.mul_comm _ a, sumF_left]

theorem sumF_zero (n : Nat) : sumF (fun _ : Fin n => (0 : Int)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumF, ih]

theorem sumF_swap {m n} (f : Fin m → Fin n → Int) :
    sumF (fun i => sumF (fun j => f i j)) =
      sumF (fun j => sumF (fun i => f i j)) := by
  induction m with
  | zero => simp [sumF, sumF_zero]
  | succ m ih =>
    rw [show sumF (fun i : Fin (m+1) => sumF (fun j => f i j)) =
      sumF (fun j => f 0 j) + sumF (fun i : Fin m => sumF (fun j => f i.succ j)) from rfl]
    rw [ih]
    change _ = sumF (fun j => f 0 j + sumF (fun i : Fin m => f i.succ j))
    rw [sumF_add]

def mul {m n p} (A : Mat m n) (B : Mat n p) : Mat m p :=
  fun i j => sumF (fun k => A i k * B k j)

def mv {m n} (A : Mat m n) (x : Vec n) : Vec m :=
  fun i => sumF (fun j => A i j * x j)

theorem mv_mul {m n p} (A : Mat m n) (B : Mat n p) (x : Vec p) (i : Fin m) :
    mv (mul A B) x i = mv A (mv B x) i := by
  simp only [mv, mul]
  simp only [← sumF_right, ← sumF_left]
  simp only [Int.mul_assoc]
  exact sumF_swap _

theorem mv_scale {m n} (A : Mat m n) (x : Vec n) (k : Int) (i : Fin m) :
    mv A (fun j => k * x j) i = k * mv A x i := by
  simp only [mv, ← sumF_left, Int.mul_left_comm]

def Saturated {m n} (A : Mat m n) : Prop :=
  ∀ (k : Int) (b : Vec m) (x : Vec n), k ≠ 0 →
    (∀ i, k * b i = mv A x i) → ∃ y : Vec n, ∀ i, mv A y i = b i

theorem saturated_of_generalized_inverse {m n} (A : Mat m n) (B : Mat n m)
    (h : ∀ i j, mul (mul A B) A i j = A i j) : Saturated A := by
  intro k b x hk hx
  have hm : mul (mul A B) A = A := by
    funext i j; exact h i j
  refine ⟨mv B b, ?_⟩
  intro i
  have hxb : (fun i => k * b i) = mv A x := funext hx
  have he : k * mv A (mv B b) i = k * b i := by
    rw [← mv_scale A (mv B b), show (fun j => k * mv B b j) = mv B (fun j => k * b j) from
      funext (fun j => (mv_scale B b k j).symm), hxb]
    rw [← mv_mul A B (mv A x), ← mv_mul (mul A B) A x, hm, ← hx i]
  exact Int.eq_of_mul_eq_mul_left hk he

-- The exact oriented simplicial boundary, including every triangular row of
-- the ambient vertex set. Tetrahedra and triangles are in increasing order.
def triangles (n : Nat) : List (List Nat) :=
  (List.range n).flatMap fun i =>
    (List.range n).flatMap fun j =>
      (List.range n).filterMap fun k => if i < j && j < k then some [i,j,k] else none

def coeff (f t : List Nat) : Int :=
  ((List.range 4).map fun i => if t.eraseIdx i == f then (if i % 2 == 0 then 1 else -1) else 0).sum

def boundary (n : Nat) (ts : List (List Nat)) : Mat (triangles n).length ts.length :=
  fun i j => coeff ((triangles n).getD i.val []) (ts.getD j.val [])

def literal (m n : Nat) (rows : List (List Int)) : Mat m n :=
  fun i j => (rows.getD i.val []).getD j.val 0


set_option maxHeartbeats 0
set_option maxRecDepth 100000
def tets0 : List (List Nat) := [[0,1,2,3], [0,1,2,4], [0,1,3,4], [0,2,3,4], [1,2,3,4]]
def A0 : Mat 10 5 := boundary 5 tets0
def B0 : Mat 5 10 := literal 5 10 [
  [0,0,0,0,0,0,1,0,0,0],
  [-1,0,0,0,0,0,-1,0,0,0],
  [0,-1,0,0,0,0,1,0,0,0],
  [0,0,0,-1,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0]
]
theorem inverse0 : ∀ i j, mul (mul A0 B0) A0 i j = A0 i j := by decide
theorem saturated0 : Saturated A0 := saturated_of_generalized_inverse A0 B0 inverse0
#print axioms saturated0

def tets1 : List (List Nat) := [[0,1,2,3], [0,1,2,4], [0,1,2,5], [0,1,3,4], [0,1,3,5], [0,1,4,5], [0,2,3,4], [0,2,3,5], [0,2,4,5], [0,3,4,5], [1,2,3,4], [1,2,3,5], [1,2,4,5], [1,3,4,5], [2,3,4,5]]
def A1 : Mat 20 15 := boundary 6 tets1
def B1 : Mat 15 20 := literal 15 20 [
  [0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0],
  [-1,0,0,0,0,0,0,0,0,0,-1,-1,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],
  [0,-1,0,0,0,0,0,0,0,0,1,0,0,-1,0,0,0,0,0,0],
  [0,0,-1,0,0,0,0,0,0,0,0,1,0,1,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0],
  [0,0,0,0,-1,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,0],
  [0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,0,0,1,0,0,0],
  [0,0,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
]
theorem inverse1 : ∀ i j, mul (mul A1 B1) A1 i j = A1 i j := by decide
theorem saturated1 : Saturated A1 := saturated_of_generalized_inverse A1 B1 inverse1
#print axioms saturated1

def tets2 : List (List Nat) := [[0,1,2,3], [0,1,2,4], [0,1,2,5], [0,1,3,5], [0,1,4,5], [0,2,3,4], [0,2,4,5], [0,3,4,5], [1,2,3,4], [1,2,3,5], [1,3,4,5], [2,3,4,5]]
def A2 : Mat 20 12 := boundary 6 tets2
def B2 : Mat 12 20 := literal 12 20 [
  [0,0,0,0,-1,0,0,0,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,1,0,1,0,0,0,0,0,0],
  [-1,0,0,0,1,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,0],
  [0,-1,0,0,-1,0,0,0,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [0,0,-1,0,0,0,0,0,0,0,0,1,0,1,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0],
  [0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,0,0,1,0,0,0],
  [0,0,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0],
  [0,0,0,0,-1,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
]
theorem inverse2 : ∀ i j, mul (mul A2 B2) A2 i j = A2 i j := by decide
theorem saturated2 : Saturated A2 := saturated_of_generalized_inverse A2 B2 inverse2
#print axioms saturated2

def tets3 : List (List Nat) := [[0,1,2,3], [0,1,2,6], [0,1,3,4], [0,1,3,5], [0,1,4,5], [0,1,5,6], [0,2,3,5], [0,2,3,6], [0,2,4,5], [0,2,4,6], [0,3,4,6], [0,4,5,6], [1,2,3,4], [1,2,4,5], [1,2,4,6], [1,2,5,6], [1,3,4,6], [1,3,5,6], [2,3,4,5], [2,3,5,6], [3,4,5,6]]
def A3 : Mat 35 21 := boundary 7 tets3
def B3 : Mat 21 35 := literal 21 35 [
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0],
  [-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,0],
  [0,-1,0,0,0,0,0,0,0,0,1,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,0],
  [0,-1,-1,0,0,0,0,0,0,0,1,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0],
  [0,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,-1,0,0,0],
  [0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,-1,-1,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,0],
  [0,0,0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,-1,0,0,0],
  [0,1,0,0,0,0,0,0,0,-1,-1,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,-1,-1,0,0,0,0,0,0,0,0],
  [0,1,1,0,0,0,0,-1,0,0,-1,0,-1,0,0,-1,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0],
  [0,-1,-1,0,0,0,0,0,0,0,1,0,0,0,0,1,0,0,0,0,0,0,-1,0,0,1,1,0,0,0,0,0,0,0,0],
  [0,1,1,0,0,0,0,0,0,0,-1,0,0,0,0,-1,-1,0,0,0,0,0,1,0,0,0,-1,0,0,0,0,1,0,0,0],
  [0,-1,-1,0,0,0,0,0,0,0,1,0,0,0,0,1,0,-1,0,0,0,0,-1,0,0,1,1,0,0,0,0,0,0,0,0],
  [0,-1,0,0,0,0,0,0,0,0,1,0,0,0,0,1,0,0,0,-1,0,0,0,0,0,0,1,0,0,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,0,0,1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
]
theorem inverse3 : ∀ i j, mul (mul A3 B3) A3 i j = A3 i j := by decide
theorem saturated3 : Saturated A3 := saturated_of_generalized_inverse A3 B3 inverse3
#print axioms saturated3

def tets4 : List (List Nat) := [[0,1,2,4], [0,1,2,5], [0,1,3,4], [0,1,3,6], [0,1,4,5], [0,1,4,6], [0,2,3,4], [0,2,3,6], [0,2,5,6], [0,3,4,5], [0,3,4,6], [0,3,5,6], [1,2,3,5], [1,2,3,6], [1,2,4,5], [1,2,5,6], [1,3,4,5], [1,4,5,6], [2,3,4,6], [2,3,5,6], [2,4,5,6]]
def A4 : Mat 35 21 := boundary 7 tets4
def B4 : Mat 21 35 := literal 21 35 [
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],
  [-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0],
  [1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0],
  [-1,-1,0,-1,0,0,0,0,0,0,0,0,-1,0,0,0,-1,0,0,-1,0,0,0,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [1,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],
  [0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0],
  [0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],
  [0,0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0],
  [1,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],
  [-1,0,0,-1,0,0,0,0,0,0,0,0,-1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0],
  [0,0,0,0,0,0,-1,0,0,-1,0,0,0,0,0,0,-1,0,0,-1,0,0,0,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [-1,0,0,-1,0,0,0,0,0,0,-1,0,-1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0],
  [1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,-1,0,0,0,0,0,0,0,1,0,0,1,0,0,0],
  [-1,0,0,-1,0,0,0,0,0,0,0,0,-1,0,0,-1,-1,0,0,0,1,0,0,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0],
  [0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,0,-1,0,0,-1,0,0,0,0,0,0,0,1,0,0,1,0,0,0],
  [1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,-1,0,0,-1,0,0,0],
  [0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,-1,0,0,1,0,0,0,0,0,0],
  [1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,-1,0,0,0,0,0,-1,0,1,0,0,1,0,0,0],
  [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
]
theorem inverse4 : ∀ i j, mul (mul A4 B4) A4 i j = A4 i j := by decide
theorem saturated4 : Saturated A4 := saturated_of_generalized_inverse A4 B4 inverse4
#print axioms saturated4

end RegularIncidence12
