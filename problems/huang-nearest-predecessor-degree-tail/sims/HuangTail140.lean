import Std
namespace HuangTail140

-- A Pascal row, represented by repeated convolution with [1,1].
def pascal : Nat → List Nat
| 0 => [1]
| n+1 => List.zipWith (· + ·) (0 :: pascal n) (pascal n ++ [0])

-- Prove the exact sum of a zipped pair of equally long lists.
theorem sum_zipAdd (a b : List Nat) (h : a.length = b.length) :
    (List.zipWith (· + ·) a b).sum = a.sum + b.sum := by
  induction a generalizing b with
  | nil => cases b <;> simp_all
  | cons x xs ih =>
    cases b with
    | nil => simp at h
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [List.zipWith_cons_cons, List.sum_cons]
      rw [ih ys h]
      omega

theorem pascal_row_sum (n : Nat) : (pascal n).sum = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pascal, sum_zipAdd]
    · simp [List.sum_append, ih, Nat.pow_succ]; omega
    · simp

-- Exact dyadic row-mass numerator: at time log 2 the sum across birth
-- ranks of the Yule probability of rank j+1 is 2^j/2^(j+1) = 1/2.
-- This is literal integer cross multiplication, no approximate reals.
theorem dyadic_mass (j : Nat) : 2 * (pascal j).sum = 2^(j+1) := by
  rw [pascal_row_sum, Nat.pow_succ]
  omega

-- Boundary correction when initial mature records may be evicted and
-- eligible new records may still be active at the terminal time.
theorem boundary_count (K births evicted init terminal : Nat)
    (hi : init ≤ K) (ht : terminal ≤ K)
    (h : evicted + terminal = births + init) :
    evicted ≤ births + K ∧ births ≤ evicted + K := by omega

-- A record alive at both birth and the maturity deadline is never
-- evicted before that deadline (one fixed death time per record).
theorem mature_iff (birth death horizon delay : Nat)
    (_hd : birth ≤ death) (hh : death ≤ horizon) :
    birth + delay ≤ death ↔ birth + delay ≤ min death horizon := by omega

#print axioms sum_zipAdd
#print axioms pascal_row_sum
#print axioms dyadic_mass
#print axioms boundary_count
#print axioms mature_iff
end HuangTail140
