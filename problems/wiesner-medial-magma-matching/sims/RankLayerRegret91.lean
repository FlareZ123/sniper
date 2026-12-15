import Std

namespace RankLayerRegret91

/-- The triangular number C(n,2), without division or subtraction. -/
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

def ones : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + ones bs

/-- Sum of the zero-based indices of the true entries. -/
def rankSum : List Bool → Nat
  | [] => 0
  | _::bs => rankSum bs + ones bs

/-- Number of (false,true) pairs in increasing index order. -/
def inversions : List Bool → Nat
  | [] => 0
  | b::bs => inversions bs + if b then 0 else ones bs

theorem exact_inversion (bs : List Bool) :
    rankSum bs = tri (ones bs) + inversions bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    cases b <;> simp [rankSum, ones, inversions, Nat.add_comm 1 (ones bs), tri] at * <;> omega

/-- Weighted false entries below pivot and true entries above pivot.
    Recursing down a positive pivot gives head weight p+1 if false. -/
def pivotCost : List Bool → Nat → Nat
  | [], _ => 0
  | b::bs, 0 => rankSum (b::bs)
  | b::bs, p+1 => pivotCost bs p + if b then 0 else p+1

theorem pivot_balance (bs : List Bool) (p : Nat) (hp : p ≤ bs.length) :
    pivotCost bs p + p * ones bs = rankSum bs + tri (p+1) := by
  induction bs generalizing p with
  | nil =>
    have : p = 0 := by simpa using hp
    subst p
    rfl
  | cons b bs ih =>
    cases p with
    | zero => simp [pivotCost, tri]
    | succ p =>
      have hp' : p ≤ bs.length := by simpa using hp
      have hh := ih p hp'
      cases b <;> simp [pivotCost, ones, rankSum, tri, Nat.succ_mul, Nat.mul_add] at * <;> omega

theorem triangle_square (p : Nat) : tri p + tri (p+1) = p*p := by
  induction p with
  | zero => rfl
  | succ p ih =>
    simp [tri, Nat.succ_mul, Nat.mul_succ] at *
    omega

theorem triangle_rectangle (p : Nat) : tri (p+1) + tri (p+1) = p*(p+1) := by
  have h := triangle_square p
  simp [tri, Nat.mul_succ] at *
  omega

theorem exact_fixed_pivot (bs : List Bool) (p : Nat) (hp : p ≤ bs.length)
    (hc : ones bs = p ∨ ones bs = p+1) :
    rankSum bs = tri (ones bs) + pivotCost bs p := by
  have h := pivot_balance bs p hp
  rcases hc with hc|hc
  · rw [hc] at h ⊢
    have h' := triangle_square p
    omega
  · rw [hc] at h ⊢
    have h' := triangle_rectangle p
    omega

/-- A direct list formulation of incoming-group pair minima. -/
def pairMin : List Nat → Nat
  | [] => 0
  | a::as => (as.map (Nat.min a)).sum + pairMin as

def groups : Nat → List (List Nat)
  | 0 => [[]]
  | 1 => [[1]]
  | 2 => [[2],[1,1]]
  | 3 => [[3],[2,1],[1,1,1]]
  | 4 => [[4],[3,1],[2,2],[2,1,1],[1,1,1,1]]
  | _ => []

def loss (n : Nat) (p : List Nat) : Nat := tri n - pairMin p

theorem losses_zero : (groups 0).map (loss 0) = [0] := by decide

theorem losses_one : (groups 1).map (loss 1) = [0] := by decide

theorem losses_two : (groups 2).map (loss 2) = [1,0] := by decide

theorem losses_three : (groups 3).map (loss 3) = [3,2,0] := by decide

theorem losses_four : (groups 4).map (loss 4) = [6,5,4,3,0] := by decide

#print axioms exact_inversion
#print axioms exact_fixed_pivot
#print axioms losses_four
end RankLayerRegret91
