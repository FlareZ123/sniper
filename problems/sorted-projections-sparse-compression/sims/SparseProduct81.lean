import Lean

/-! Finite arithmetic cores for the tensor-switching extension. The real
projection kernels and linear-code injectivity argument are analytic. -/
namespace SparseProduct81
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem sum_ge_mul (xs : List Nat) (m : Nat)
    (h : ∀ x ∈ xs, m ≤ x) : xs.length * m ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : m ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, m ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.add_mul]
    omega

-- Once the linear projection on the active slice support is injective,
-- every nonzero slice lies in the stronger kernel of the remaining blocks.
theorem relative_distance_step (sizes : List Nat) (d1 d2 e1 e2 : Nat)
    (hcount : d1 ≤ sizes.length)
    (hbase : ∀ x ∈ sizes, d2 ≤ x)
    (hstrong : sizes.length < e1 → ∀ x ∈ sizes, e2 ≤ x) :
    min (e1*d2) (d1*e2) ≤ sizes.sum := by
  by_cases h : e1 ≤ sizes.length
  · have hb := sum_ge_mul sizes d2 hbase
    exact Nat.le_trans (Nat.min_le_left _ _)
      (Nat.le_trans (Nat.mul_le_mul_right d2 h) hb)
  · have ht : sizes.length < e1 := by omega
    have hb := sum_ge_mul sizes e2 (hstrong ht)
    exact Nat.le_trans (Nat.min_le_right _ _)
      (Nat.le_trans (Nat.mul_le_mul_right e2 hcount) hb)

-- The exact projection charge of a signed integer list.
abbrev Signed := List (Int × Int)
def charge (xs : Signed) (t : Int) : Int :=
  (xs.map fun p => if p.1 = t then p.2 else 0).sum

def convCharge (xs ys : Signed) (t : Int) : Int :=
  (ys.map fun p => p.2 * charge xs (t-p.1)).sum

theorem sum_map_zero (xs : List (Int × Int)) (f : Int × Int → Int)
    (h : ∀ p ∈ xs, f p = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ p ∈ xs, f p = 0 := by
      intro p hp
      exact h p (by simp [hp])
    simp [hx, ih ht]

theorem conv_zero_left (xs ys : Signed) (h : ∀ t, charge xs t = 0) (t : Int) :
    convCharge xs ys t = 0 := by
  unfold convCharge
  apply sum_map_zero
  intro p hp
  simp [h]

-- Integer dyadic-band certificate: successive ratios are at most 9/8,
-- the listed breakpoints are 3^v/2^floor(log2(3^v)) times 512.
def breakpoints : List Nat := [512,576,648,729,768,864,972,1024]
theorem dyadic_ratios :
  (breakpoints.zip breakpoints.tail).all (fun (a,b) => decide (8*b ≤ 9*a)) = true := by decide

theorem dyadic_values :
  breakpoints = [512,512*9/8,512*81/64,729,512*3/2,512*27/16,512*243/128,1024] := by decide

def exponentMargins : List (Nat × Nat) := (List.range 7).flatMap fun v =>
  (List.range 3).map fun s => (2^(5*v+25-s),3^(4*v+8))
theorem exponent_margin : exponentMargins.all (fun (a,b) => decide (b < a)) = true := by decide

-- Sharp concrete first product sizes; N=(prod(2*q_i))/2.
theorem example_sizes :
  (2*3*2*1/2 = 6) ∧ (2*4*2*1/2 = 8) ∧
  (2*2*2*4/2 = 16) ∧ (2*4*2*4/2 = 32) := by decide

#print axioms sum_ge_mul
#print axioms relative_distance_step
#print axioms sum_map_zero
#print axioms conv_zero_left
#print axioms dyadic_ratios
#print axioms dyadic_values
#print axioms exponent_margin
#print axioms example_sizes
end SparseProduct81
