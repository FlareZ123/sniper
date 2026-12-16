import Std

namespace Harshad82

-- This core checks the arithmetic argument for ANY scale-invariant digit-sum
-- function. For actual base-b digit sum, the hypotheses follow by shifting
-- a digit expansion (proved in the accompanying manuscript).

theorem scale_parent (a : Nat → Nat) (s : Nat → Nat) (b : Nat)
    (step : ∀ i, a (i+1) = a i * s (a (i+1)))
    (positive : ∀ i, 0 < s (a (i+1)))
    (scale : ∀ x k, s (x * b^k) = s x)
    (i j k : Nat) (h : a (i+1) * b^k = a (j+1)) :
    a i * b^k = a j := by
  have hs : s (a (j+1)) = s (a (i+1)) := by rw [← h, scale]
  calc
    a i * b^k = a j := by
      apply Nat.eq_of_mul_eq_mul_right (positive i)
      calc
        (a i * b^k) * s (a (i+1)) = (a i * s (a (i+1))) * b^k := by
          rw [Nat.mul_assoc, Nat.mul_comm (b^k), ← Nat.mul_assoc]
        _ = a (i+1) * b^k := by rw [← step i]
        _ = a (j+1) := h
        _ = a j * s (a (i+1)) := by rw [← hs, ← step j]

theorem scale_ancestor (a : Nat → Nat) (s : Nat → Nat) (b : Nat)
    (step : ∀ i, a (i+1) = a i * s (a (i+1)))
    (positive : ∀ i, 0 < s (a (i+1)))
    (scale : ∀ x k, s (x * b^k) = s x)
    (i d k : Nat) (h : a i * b^k = a (i+d)) :
    a 0 * b^k = a d := by
  induction i with
  | zero => simpa using h
  | succ i ih =>
    have heq : i+1+d = i+d+1 := by omega
    rw [heq] at h
    exact ih (scale_parent a s b step positive scale i (i+d) k h)

theorem no_scale_repeat_from_one (a : Nat → Nat) (s : Nat → Nat) (b : Nat)
    (start : a 0 = 1) (one : s 1 = 1)
    (step : ∀ i, a (i+1) = a i * s (a (i+1)))
    (strict : ∀ i, 1 < s (a (i+1)))
    (scale : ∀ x k, s (x * b^k) = s x)
    (i d k : Nat) (hd : 0 < d) : a i * b^k ≠ a (i+d) := by
  intro h
  have ha := scale_ancestor a s b step (fun i => Nat.zero_lt_of_lt (strict i)) scale i d k h
  have hs : s (a d) = 1 := by rw [← ha, start, scale, one]
  obtain ⟨j,rfl⟩ : ∃ j, d = j+1 := ⟨d-1, by omega⟩
  have := strict j
  omega

-- Abstract exact finite-tree certificate: if the complete reachable frontier
-- is empty, no chain of that length exists, independent of how successors are
-- computed. The C++ replay supplies the finite frontier computation.
def frontier {α : Type} (succ : α → List α) (start : α) : Nat → List α
  | 0 => [start]
  | n+1 => (frontier succ start n).flatMap succ

theorem path_mem_frontier {α : Type} (succ : α → List α) (start : α)
    (a : Nat → α) (h0 : a 0 = start) (step : ∀ i, a (i+1) ∈ succ (a i))
    (n : Nat) : a n ∈ frontier succ start n := by
  induction n with
  | zero => simp [frontier, h0]
  | succ n ih =>
    rw [frontier, List.mem_flatMap]
    exact ⟨a n, ih, step n⟩

theorem empty_frontier_no_infinite_path {α : Type} (succ : α → List α) (start : α)
    (n : Nat) (empty : frontier succ start n = []) :
    ¬ ∃ a : Nat → α, a 0 = start ∧ ∀ i, a (i+1) ∈ succ (a i) := by
  intro ⟨a,h0,hs⟩
  have hm := path_mem_frontier succ start a h0 hs n
  rw [empty] at hm
  exact List.not_mem_nil hm

#print axioms scale_parent
#print axioms scale_ancestor
#print axioms no_scale_repeat_from_one
#print axioms path_mem_frontier
#print axioms empty_frontier_no_infinite_path
end Harshad82
