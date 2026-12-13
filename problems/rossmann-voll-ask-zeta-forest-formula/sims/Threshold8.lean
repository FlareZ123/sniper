import Std
namespace Threshold8

def countAbove (weights : List Nat) (t : Nat) : Nat := weights.countP (fun w => decide (t < w))
def layerSum (weights : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => layerSum weights k + countAbove weights k

theorem layer_cons (w : Nat) (weights : List Nat) (k : Nat) :
  layerSum (w::weights) k = layerSum weights k + min k w := by
  induction k with
  | zero => simp [layerSum]
  | succ k ih =>
    rw [layerSum,layerSum,ih]
    simp [countAbove,List.countP_cons]
    by_cases h : k < w
    · simp [h, Nat.min_eq_left (show k ≤ w by omega), Nat.min_eq_left (show k+1 ≤ w by omega)]; omega
    · simp [h, Nat.min_eq_right (show w ≤ k by omega), Nat.min_eq_right (show w ≤ k+1 by omega)]
      omega

theorem layer_nil (k : Nat) : layerSum [] k = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [layerSum, countAbove, ih]

theorem layer_eq_sum (weights : List Nat) (k : Nat) (h : ∀ w ∈ weights, w ≤ k) :
  layerSum weights k = weights.sum := by
  induction weights with
  | nil => simp [layer_nil]
  | cons w ws ih =>
    rw [layer_cons,ih (fun u hu => h u (by simp [hu])),Nat.min_eq_right (h w (by simp))]
    simp [Nat.add_comm]

theorem layer_mono (a b : List Nat) (k : Nat)
  (h : ∀ t < k, countAbove a t ≤ countAbove b t) : layerSum a k ≤ layerSum b k := by
  induction k with
  | zero => simp [layerSum]
  | succ k ih =>
    rw [layerSum,layerSum]
    exact Nat.add_le_add (ih (fun t ht => h t (by omega))) (h k (by omega))

-- If the weight list of one basis simultaneously realizes the maximum count at
-- every positive threshold, then it maximizes total weight among all bases.
theorem prefix_optimal (bases : List (List Nat)) (B : List Nat) (k : Nat)
  (bounded : ∀ C ∈ bases, ∀ w ∈ C, w ≤ k)
  (boundB : ∀ w ∈ B, w ≤ k)
  (h : ∀ C ∈ bases, ∀ t < k, countAbove C t ≤ countAbove B t) :
  ∀ C ∈ bases, C.sum ≤ B.sum := by
  intro C hC
  rw [← layer_eq_sum C k (bounded C hC), ← layer_eq_sum B k boundB]
  exact layer_mono C B k (h C hC)

#print axioms layer_eq_sum
#print axioms prefix_optimal
end Threshold8
