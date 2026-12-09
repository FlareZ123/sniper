import Std
namespace ProjectedReview60

structure Step (m : Nat) where
  proj : Fin m → Int
  cost : Int
  leftGen : Nat
  rightGen : Nat

-- Use ordinary finite lists; arbitrary partitions arise by permutation.
def sumProj {m : Nat} (xs : List (Step m)) (j : Fin m) : Int := (xs.map (fun x => x.proj j)).sum
def sumCost {m : Nat} (xs : List (Step m)) : Int := (xs.map Step.cost).sum
def leftCount {m : Nat} (xs : List (Step m)) : Nat := (xs.map Step.leftGen).sum
def rightCount {m : Nat} (xs : List (Step m)) : Nat := (xs.map Step.rightGen).sum

private theorem int_sum_perm {α : Type} (f : α → Int) {xs ys : List α}
    (h : xs.Perm ys) : (xs.map f).sum=(ys.map f).sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [Int.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem paired_counts {m : Nat} (xs : List (Step m))
    (h : ∀ x ∈ xs, x.leftGen=x.rightGen) : leftCount xs=rightCount xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [leftCount,rightCount] at ht ⊢
    omega

-- A proper zero-projection partition of an F witness has a positive
-- cost piece. Thus one of the two proper subpairs is already a witness.
theorem f_partition {m : Nat} (xs a b : List (Step m))
    (hperm : xs.Perm (a++b))
    (hzero : ∀ j, sumProj xs j=0)
    (ha : ∀ j, sumProj a j=0) (hcost : 0<sumCost xs) :
    (∀ j, sumProj b j=0) ∧ (0<sumCost a ∨ 0<sumCost b) := by
  have hC := int_sum_perm Step.cost hperm
  simp [sumCost] at hcost ⊢
  simp [List.map_append,List.sum_append] at hC
  constructor
  · intro j
    have H := int_sum_perm (fun x : Step m => x.proj j) hperm
    simp [List.map_append,List.sum_append] at H
    have hz := hzero j
    have hza := ha j
    simp [sumProj] at hz hza ⊢
    omega
  · omega

-- In the complement of F, a zero-projection ordinary piece has
-- nonpositive cost. Removing it preserves a shifted certificate and
-- strict improvement. The distinguished step is represented by shift.
theorem shifted_removal {m : Nat} (xs a b : List (Step m))
    (shift : Fin m → Int) (hperm : xs.Perm (a++b))
    (hshift : ∀ j, sumProj xs j+shift j=0)
    (ha : ∀ j, sumProj a j=0) (hcost : 0<sumCost xs)
    (hnoF : sumCost a≤0) :
    (∀ j, sumProj b j+shift j=0) ∧ 0<sumCost b := by
  have hC := int_sum_perm Step.cost hperm
  simp [sumCost] at hcost hnoF ⊢
  simp [List.map_append,List.sum_append] at hC
  constructor
  · intro j
    have H := int_sum_perm (fun x : Step m => x.proj j) hperm
    simp [List.map_append,List.sum_append] at H
    have hz := hshift j
    have hza := ha j
    simp [sumProj] at hz hza ⊢
    omega
  · omega

-- If each ordinary block between distinguished pairs has at most J-1
-- steps, the total ordinary pair count is bounded by the number of blocks.
theorem blocks_bound (xs : List Nat) (J : Nat)
    (h : ∀ x ∈ xs, x≤J) : xs.sum≤xs.length*J := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (by simp [hy]))
    simp [Nat.succ_mul]
    omega

-- Exact arithmetic of rank-adaptive compression. h<t, t<=r+1 and
-- R<=(h+1)(J-1). The bound on K forces some supported count >=H.
theorem abundant_bound (K R h t H J : Nat) (ht : h<t) (hJ : 1≤J) (hH : 1≤H)
    (hR : R≤(h+1)*(J-1))
    (hsmall : K≤t*(H-1)+R+h) : K<t*(H+J-1) := by
  have h1 := Nat.mul_le_mul_right (J-1) (show h+1≤t by omega)
  have he : J-1+1=J := by omega
  have hf : H-1+1=H := by omega
  have heq : t*(J-1)+t=t*J := by
    rw [← Nat.mul_succ, Nat.succ_eq_add_one, he]
  have hsum : t*(H-1)+t*J=t*(H+J-1) := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

-- Nonminimum-degree occurrences cost at least one, so a candidate with
-- c<E* at k>=Q+E*-1 contains >=Q minimum-degree occurrences.
theorem threshold (k Q E c bad : Nat) (hc : c<E) (hb : bad≤c)
    (hk : Q+E-1≤k) : Q≤k-bad := by omega

#print axioms paired_counts
#print axioms f_partition
#print axioms shifted_removal
#print axioms blocks_bound
#print axioms abundant_bound
#print axioms threshold
end ProjectedReview60
