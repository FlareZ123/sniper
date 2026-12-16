import Std

namespace TreeInversion12

def area (h : Int) : List Nat → Int
  | [] => 0
  | m :: ms => let k := h + Int.ofNat m - 1; k + area k ms

def triangular : Nat → Int
  | 0 => 0
  | n+1 => triangular n + Int.ofNat (n+1)

def weighted : List Nat → Int
  | [] => 0
  | m::ms => Int.ofNat (ms.length+1) * Int.ofNat m + weighted ms

theorem area_formula (ms : List Nat) (h : Int) :
    area h ms = Int.ofNat ms.length * h + weighted ms - triangular ms.length := by
  induction ms generalizing h with
  | nil => simp [area, weighted, triangular]
  | cons m ms ih =>
    simp only [area, weighted, List.length_cons, triangular, ih]
    change h + Int.ofNat m - 1 + (Int.ofNat ms.length * (h + Int.ofNat m - 1) + weighted ms - triangular ms.length) = (Int.ofNat ms.length + 1) * h + ((Int.ofNat ms.length + 1) * Int.ofNat m + weighted ms) - (triangular ms.length + (Int.ofNat ms.length + 1))
    simp only [Int.mul_sub, Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul]
    omega

def total : List Nat → Int
  | [] => 0
  | m::ms => Int.ofNat m + total ms

def indexWeight : List Nat → Int
  | [] => 0
  | m::ms => Int.ofNat m + indexWeight ms + total ms

theorem weight_sum (ms : List Nat) :
    weighted ms + indexWeight ms = (Int.ofNat ms.length + 1) * total ms := by
  induction ms with
  | nil => simp [weighted, indexWeight, total]
  | cons m ms ih =>
    simp only [weighted, indexWeight, total, List.length_cons]
    change (Int.ofNat ms.length+1)*Int.ofNat m + weighted ms + (Int.ofNat m + indexWeight ms + total ms) = (Int.ofNat ms.length+1+1)*(Int.ofNat m+total ms)
    simp only [Int.mul_add, Int.add_mul, Int.one_mul] at ih ⊢
    omega

theorem parking_area (ms : List Nat) (h : total ms = Int.ofNat ms.length) :
    area 0 ms = (Int.ofNat ms.length+1)*Int.ofNat ms.length - triangular ms.length - indexWeight ms := by
  have hw := weight_sum ms
  rw [h] at hw
  rw [area_formula]
  simp only [Int.mul_zero, Int.zero_add]
  omega

theorem twice_triangular (n : Nat) : 2 * triangular n = Int.ofNat n * (Int.ofNat n + 1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    change 2 * (triangular n + (Int.ofNat n + 1)) = (Int.ofNat n+1)*(Int.ofNat n+1+1)
    simp only [Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul] at ih ⊢
    omega

theorem parking_area_exact (ms : List Nat) (h : total ms = Int.ofNat ms.length) :
    area 0 ms = triangular ms.length - indexWeight ms := by
  have ha := parking_area ms h
  have ht := twice_triangular ms.length
  rw [Int.mul_comm (Int.ofNat ms.length + 1)] at ha
  omega

-- A path that can return to zero in n steps, each dropping by at most one,
-- has starting height at most n. No infinite-matrix convergence is needed.
def returns : Nat → Nat → Prop
  | 0, h => h = 0
  | n+1, h => ∃ k : Nat, h ≤ k+1 ∧ returns n k

theorem height_bound (n h : Nat) (hr : returns n h) : h ≤ n := by
  induction n generalizing h with
  | zero => change h = 0 at hr; omega
  | succ n ih =>
    obtain ⟨k,hk,hrk⟩ := hr
    have hb := ih k hrk
    omega

#print axioms twice_triangular
#print axioms parking_area_exact
#print axioms height_bound
#print axioms area_formula
#print axioms weight_sum
#print axioms parking_area
end TreeInversion12
